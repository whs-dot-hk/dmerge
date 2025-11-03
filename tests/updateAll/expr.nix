{
  merge,
  updateAll,
}: let
  merged = {
    ok =
      merge {
        a.b = [
          {c = "c";} # 0
          {d = "d";} # 1
        ];
      } {
        a.b = updateAll [
          {e = "e";}
        ];
      };
    ok2 =
      merge {
        "foo.yaml" = {bar = [1 2 3];};
      } {
        "foo.yaml" = {bar = updateAll [4 5];};
      };
    ok3 =
      merge {
        list = ["a" "b" "c"];
      } {
        list = updateAll [];
      };
  };

  inherit (builtins) deepSeq mapAttrs tryEval;
in
  mapAttrs (_: x: tryEval (deepSeq x x)) merged
