"""Comprueba los filtros de estas tres reglas sin simular el motor de Wazuh."""
from pathlib import Path
import re
from xml.etree import ElementTree

rules = ElementTree.parse(Path(__file__).with_name("terreta_rules.xml")).findall("rule")
group = "DL_Contratos_Lectura"


def check(source, fields, expected):
    matches = []
    for rule in rules:
        parent = rule.findtext("if_sid") or rule.findtext("decoded_as")
        if parent == source and all(
            re.search(f.text, fields.get(f.attrib["name"], ""))
            for f in rule.findall("field")
        ):
            matches.append(rule.attrib["id"])
    if matches != expected:
        raise AssertionError((fields, matches, expected))


if __name__ == "__main__":
    for status, target, expected in [
        ("allowed_member", group, []),
        ("unexpected_member", group, ["110901"]),
        ("unexpected_member", "GG_Recepcion", []),
    ]:
        check("json", {"terreta_event": status, "group_name": target}, expected)

    for parent, event, target, expected in [
        ("60141", "4728", "GG_Recepcion", ["110902"]),
        ("60141", "4728", "GG_Otro", []),
        ("60141", "4729", "GG_Recepcion", []),
        ("60144", "4732", group, ["110903"]),
        ("60144", "4732", group.lower(), ["110903"]),
        ("60144", "4732", "DL_Otro", []),
        ("60144", "4733", group, []),
        ("60144", "4732", group + "_copia", []),
    ]:
        check(parent, {"win.system.eventID": event,
                       "win.eventdata.targetUserName": target}, expected)
    print("11 casos de filtros verificados")
