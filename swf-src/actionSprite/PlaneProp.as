package actionSprite
{
   import flash.geom.ColorTransform;
   
   // LUVA VERMELHA (arremesso). Reaproveita a classe PlaneProp, que o jogo nunca sorteava:
   // o FFDec só substitui classes que já existem no SWF.
   public class PlaneProp extends AbstractProp
   {
      
      private var _robot:AbstractRobot;
      
      public function PlaneProp(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override internal function changeStage(param1:AbstractRobot) : void
      {
         super.changeStage(param1);
         param1.throwFn = throwBomb;
         if(param1.vehicle == "")
         {
            param1.hitMove.hitHandleArr = param1.gloveHandle;
         }
         param1.propDelay = this;
         param1.footMcNum = 2;
         param1.setFootMc();
         _robot = param1;
      }
      
      override protected function setNum() : void
      {
         _propNum = 6;
      }
      
      override protected function setProp() : void
      {
         super.setProp();
         _mc.transform.colorTransform = new ColorTransform(1,0.2,0.2);
      }
      
      // Chamada quando o personagem empurra algo na casa (param1,param2).
      private function throwBomb(param1:int, param2:int) : void
      {
         var dx:int = 0;
         var dy:int = 0;
         var bomb:Bomb = _map.getBomb(param1,param2);
         if(bomb == null)
         {
            return;
         }
         switch(_robot.robotDirect)
         {
            case "_Up":
               dy = -1;
               break;
            case "_Down":
               dy = 1;
               break;
            case "_Left":
               dx = -1;
               break;
            case "_Right":
               dx = 1;
         }
         // só arremessa se houver um bloco logo depois da bomba
         if(!inside(param1 + dx,param2 + dy) || _map.getBox(param1 + dx,param2 + dy) == null)
         {
            return;
         }
         if(freeCell(param1 + dx,param2 + dy,dx,dy) == 0)
         {
            return;
         }
         fly(bomb,param1,param2,dx,dy);
      }
      
      private function inside(param1:int, param2:int) : Boolean
      {
         return param1 >= 0 && param2 >= 0 && param1 < _map.mapWid && param2 < _map.mapHei;
      }
      
      // Distância até a primeira casa livre depois dos blocos (0 = não há onde cair).
      private function freeCell(param1:int, param2:int, param3:int, param4:int) : int
      {
         var n:int = 1;
         while(inside(param1 + param3 * (n - 1),param2 + param4 * (n - 1)))
         {
            if(_map.ifNull(param1 + param3 * (n - 1),param2 + param4 * (n - 1)))
            {
               return n;
            }
            n++;
         }
         return 0;
      }
      
      private function fly(bomb:Bomb, startX:int, startY:int, dx:int, dy:int) : void
      {
         var wid:int = _game.gridWid;
         var fromX:Number = startX * wid;
         var fromY:Number = startY * wid;
         var cells:int = freeCell(startX + dx,startY + dy,dx,dy);
         var frame:int = 0;
         var total:int = 8 + cells * 2;
         var step:Function = null;
         step = function():void
         {
            var t:Number = NaN;
            var toX:int = startX + dx * cells;
            var toY:int = startY + dy * cells;
            frame = frame + 1;
            t = Math.min(frame / total,1);
            bomb.xPos = fromX + (toX * wid - fromX) * t;
            bomb.yPos = fromY + (toY * wid - fromY) * t - Math.sin(Math.PI * t) * wid;
            if(t < 1)
            {
               return;
            }
            // a casa de destino pode ter sido ocupada durante o voo
            if(!_map.ifNull(toX,toY))
            {
               var more:int = freeCell(toX + dx,toY + dy,dx,dy);
               if(more > 0)
               {
                  fromX = toX * wid;
                  fromY = toY * wid;
                  startX = toX;
                  startY = toY;
                  cells = more;
                  frame = 0;
                  total = 8 + more * 2;
                  return;
               }
            }
            bomb.xPos = toX * wid;
            bomb.yPos = toY * wid;
            bomb.resetEngine();
            bomb.resetMap();
            bomb.setCell(toX,toY);
            bomb.resetDisplay();
         };
         _map.deleBomb(startX,startY);
         bomb.engineArr.splice(0);
         bomb.engineArr.push(step);
         bomb.toTopLayer();
      }
   }
}
