package actionSprite
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   
   public class AbstractRobot extends AbstractItem implements BombAdder
   {
      
      protected var _player:Player;
      
      protected var _aimArr:Point;
      
      protected var _allowBomb:int;
      
      protected var _mcFilter:InvincibilityProp;
      
      protected var _command:Dominate;
      
      protected var _baseWeapon:BaseWeapon;
      
      protected var _robotNum:int;
      
      protected var _rightFootMc:MovieClip;
      
      protected var _ifInSand:Boolean;
      
      protected var _weaponMc:MovieClip;
      
      protected var _stopMcSurrogate:Function;
      
      protected var _velocity:Number;
      
      protected var _bombNum:int;
      
      protected var _weaponPropArr:Array;
      
      protected var _ifTrans:Boolean;
      
      protected var _propDelay:AbstractProp;
      
      // luvas acumuláveis: branca (chute) e vermelha (arremesso)
      internal var kickFn:Function;
      
      internal var throwFn:Function;
      
      protected var _movFunc:Array;
      
      protected var _propArr:Array;
      
      protected var _hitMove:HitMove;
      
      protected var _footMcNum:int;
      
      protected var _coinArr:Array;
      
      protected var _drawSubs:Function;
      
      protected var _weaponDelay:AbstractWeapon;
      
      protected var _mainEngineArr:Array;
      
      protected var _bombPow:int;
      
      protected var _weaponPlay:MovieClip;
      
      protected var _bombArr:Array;
      
      protected var _leftFootMc:MovieClip;
      
      protected var _itemMc:Sprite;
      
      protected var _floorCol:uint;
      
      protected var _robotDirect:String;
      
      protected var _weapon:String;
      
      protected var _jumpSpeed:Point;
      
      protected var _currentRow:int;
      
      protected var _speed:Point;
      
      protected var _nvincibilityTimeCount:int;
      
      protected var _engineArr:Array;
      
      protected var _inEngineArr:Array;
      
      protected var _currentX:int;
      
      protected var _stageFunc:Function;
      
      protected var _currentY:int;
      
      protected var _robotVelocity:Number;
      
      protected var _nombrilContainer:Sprite;
      
      protected var _state:String;
      
      protected var _funcDelay:Function;
      
      protected var _weaponObj:AbstractWeapon;
      
      protected var _ifTransfer:Boolean;
      
      protected var _movArr:Array;
      
      protected var _bombHandleSurrogate:Function;
      
      protected var _nombrilObj:NombrilProp;
      
      protected var _resistance:Number;
      
      protected var _vehicle:String;
      
      public function AbstractRobot(param1:Game, param2:int, param3:Player)
      {
         _game = param1;
         _robotNum = param2;
         _player = param3;
         super();
         init();
      }
      
      internal function get itemMc() : Sprite
      {
         return _itemMc;
      }
      
      public function get hitMove() : HitMove
      {
         return _hitMove;
      }
      
      private function vehicleEnd() : void
      {
         initStage();
         if(_weaponDelay != null)
         {
            _weaponDelay.changeStage(this);
            _weaponObj = _weaponDelay;
            _weaponDelay = null;
         }
         if(_propDelay != null)
         {
            _propDelay.changeStage(this);
         }
      }
      
      internal function stopStage() : void
      {
         _stageFunc = stopStage;
         _mc.stop();
         if(_weaponMc != null)
         {
            _weaponMc.stop();
            _container.removeChild(_weaponMc);
            _weaponMc = null;
         }
         clearMovStage();
         _command.pauseControl();
      }
      
      internal function moveDown() : void
      {
         _speed.y += _velocity * (1 / _resistance);
         _speed.x *= _resistance;
         _speed.y *= _resistance;
         _speed.x = 0;
         downAfoul(_speed.y);
      }
      
      public function get weapon() : String
      {
         return _weapon;
      }
      
      internal function reAddEatPropHandle() : void
      {
         _mainEngineArr.push(eatPropHandle);
      }
      
      private function countDead() : void
      {
         if(_mc.currentFrame == _mc.totalFrames)
         {
            _game.control.minDeadArr(countDead);
            _game.deleRobot(this);
            if(_mc.parent != null)
            {
               _mc.parent.removeChild(_mc);
            }
            _mc = null;
            if(_container.parent != null)
            {
               _container.parent.removeChild(_container);
            }
            if(_game.gameMode != "arcade")
            {
               spitProp();
            }
         }
      }
      
      internal function resetEngineArr() : void
      {
         _engineArr = new Array(transmittalHandle,springBoardHandle,quickSandHandle,iceFaceHandle);
      }
      
      public function get nombrilObj() : NombrilProp
      {
         return _nombrilObj;
      }
      
      public function addCoinArr(param1:CoinProp) : void
      {
         _coinArr.push(param1);
         _player.coinNum += 1;
      }
      
      internal function rightAfoul(param1:Number) : void
      {
         _hitMove.rightAfoul(param1);
      }
      
      public function get bombArr() : Array
      {
         return _bombArr;
      }
      
      public function get bombPow() : int
      {
         return _bombPow;
      }
      
      public function set vehicle(param1:String) : void
      {
         _vehicle = param1;
      }
      
      protected function goInQuickSand() : void
      {
         if(_container.alpha < 0.5)
         {
            engineArr.splice(engineArr.lastIndexOf(goInQuickSand),1);
            _container.alpha = 1;
            _map.getQuickSand(xGrid,yGrid).robotTransfer(this);
            _currentX = xGrid;
            _currentY = yGrid;
            _ifTransfer = false;
            setRobotMc(_robotNum);
            if(_weaponMc != null)
            {
               _weaponMc.stop();
            }
            _map.setRobot(xGrid,yGrid,this);
            if(this.mcFilter != null)
            {
               mcFilter.restartInvincibilityEffect();
            }
            movFunc = moveStop;
            _command.startListener();
         }
         else
         {
            _container.alpha -= 0.05;
         }
      }
      
      private function nullFuc() : void
      {
      }
      
      internal function moveUp() : void
      {
         _speed.y -= _velocity * (1 / _resistance);
         _speed.x *= _resistance;
         _speed.y *= _resistance;
         _speed.x = 0;
         upAfoul(_speed.y);
      }
      
      internal function get weaponPropArr() : Array
      {
         return _weaponPropArr;
      }
      
      protected function springBoardHandle() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         if(Boolean(_map.getSpringBoard(xGrid,yGrid) as SpringBoard) && _state != "jump")
         {
            _loc1_ = this.robotDirect;
            _loc2_ = _map.getSpringBoard(xGrid,yGrid).robotJump(_loc1_,this);
            _aimArr = _loc2_[0];
            if(_aimArr != null)
            {
               outOfControl();
               _mainEngineArr.splice(_mainEngineArr.indexOf(eatPropHandle),1);
               _jumpSpeed = _loc2_[1];
               deleNombrilDis();
               if(_loc2_[2] == "x")
               {
                  movFunc = xJump;
               }
               else
               {
                  movFunc = yJump;
               }
            }
            _state = "jump";
         }
      }
      
      internal function renewStage() : void
      {
         switch(_funcDelay)
         {
            case moveLeft:
               setRobotMc(_robotNum,"_Left");
               break;
            case moveRight:
               setRobotMc(_robotNum,"_Right");
               break;
            case moveUp:
               setRobotMc(_robotNum,"_Up");
               break;
            case moveDown:
               setRobotMc(_robotNum,"_Down");
               break;
            case moveStop:
               setRobotMc(_robotNum,_robotDirect);
         }
         movFunc = _funcDelay;
         _stageFunc = null;
         _command.startListener();
      }
      
      internal function dead() : void
      {
         var _loc1_:* = 0;
         trace("dead被执行....");
         _state = "dead";
         _stageFunc = null;
         _game.soundManager.creatSound("dead");
         _weapon = "";
         _weaponObj = null;
         _propDelay = null;
         kickFn = null;
         throwFn = null;
         _command.deleRobot();
         _game.control.minEngine(robotEngine);
         clearEngineArr();
         _map.deleRobot(_currentX,_currentY,this);
         setRobotMc(_robotNum,"_Dead");
         _mc.play();
         _loc1_ = 0;
         while(_loc1_ < _container.numChildren)
         {
            if(_container.getChildAt(_loc1_) as MovieClip)
            {
               if(_container.getChildAt(_loc1_) != _mc)
               {
                  _container.removeChild(_container.getChildAt(_loc1_));
                  _loc1_--;
               }
            }
            else if(_container.getChildAt(_loc1_) as Sprite)
            {
               _container.removeChild(_container.getChildAt(_loc1_));
               _loc1_--;
            }
            _loc1_++;
         }
         _game.control.addDeadArr(countDead);
      }
      
      internal function minLife() : void
      {
      }
      
      internal function set funcDelay(param1:Function) : void
      {
         _funcDelay = param1;
      }
      
      public function set footMcNum(param1:int) : void
      {
         _footMcNum = param1;
      }
      
      public function bombRobotScore() : void
      {
         _player.killPoint += _game.robotPoint;
         _player.killNum += 1;
      }
      
      public function get baseWeapon() : BaseWeapon
      {
         return _baseWeapon;
      }
      
      internal function set command(param1:Dominate) : void
      {
         _command = param1;
      }
      
      internal function initBombHandle() : void
      {
         _bombHandleSurrogate = addBomb;
      }
      
      public function get speed() : Number
      {
         var _loc1_:Number = NaN;
         return _velocity / (1 - _resistance);
      }
      
      public function set baseWeapon(param1:BaseWeapon) : void
      {
         _baseWeapon = param1;
         _baseWeapon.changeStage(this);
      }
      
      public function set weaponObj(param1:AbstractWeapon) : void
      {
         _weaponObj = param1;
      }
      
      public function set speed(param1:Number) : void
      {
         _robotVelocity += param1;
         if(_vehicle == "")
         {
            _velocity = _robotVelocity;
         }
         _player.speedData = _robotVelocity;
      }
      
      internal function get state() : String
      {
         return _state;
      }
      
      public function get movArr() : Array
      {
         return _movArr;
      }
      
      internal function get mcFilter() : InvincibilityProp
      {
         return _mcFilter;
      }
      
      internal function pauseStage() : void
      {
         _stageFunc = pauseStage;
         _mc.stop();
         _weaponMc.gotoAndStop(1);
         clearMovStage();
         _command.pauseControl();
      }
      
      public function set bombPow(param1:int) : void
      {
         _bombPow += param1;
         _player.powerData = _bombPow;
      }
      
      protected function yJump() : void
      {
         if(mc.currentFrame > 4)
         {
            if(Math.abs(yPos - _aimArr.y * _gridWid) < 1)
            {
               movFunc = moveStop;
               addControl();
               state = null;
               _aimArr = null;
               _jumpSpeed = null;
               if(weaponMc != null)
               {
                  container.addChild(weaponMc);
               }
               reRobotMc();
               reAddEatPropHandle();
               return;
            }
            if(Math.abs(_jumpSpeed.y) < Math.abs(_aimArr.y * _gridWid - yPos))
            {
               yPos += _jumpSpeed.y;
            }
            else
            {
               yPos += _aimArr.y * _gridWid - yPos;
            }
            if(Math.abs(xPos - _aimArr.x * _gridWid) > 1)
            {
               xPos += _jumpSpeed.x;
            }
         }
      }
      
      public function bombItemScore() : void
      {
         _player.boxPoint += _game.boxPoint;
      }
      
      protected function xJump() : void
      {
         if(mc.currentFrame > 4)
         {
            if(Math.abs(xPos - _aimArr.x * _gridWid) < 1)
            {
               movFunc = moveStop;
               addControl();
               state = null;
               _aimArr = null;
               _jumpSpeed = null;
               if(weaponMc != null)
               {
                  container.addChild(weaponMc);
               }
               reRobotMc();
               reAddEatPropHandle();
               return;
            }
            if(Math.abs(_jumpSpeed.x) < Math.abs(_aimArr.x * _gridWid - xPos))
            {
               xPos += _jumpSpeed.x;
            }
            else
            {
               xPos += _aimArr.x * _gridWid - xPos;
            }
            if(Math.abs(yPos - _aimArr.y * _gridWid) > 1)
            {
               yPos += _jumpSpeed.y;
            }
         }
      }
      
      public function get engineArr() : Array
      {
         return _engineArr;
      }
      
      internal function moveRight() : void
      {
         _speed.x += _velocity * (1 / _resistance);
         _speed.x *= _resistance;
         _speed.y *= _resistance;
         _speed.y = 0;
         rightAfoul(_speed.x);
      }
      
      public function set nombrilObj(param1:NombrilProp) : void
      {
         _nombrilObj = param1;
      }
      
      internal function get robotNum() : int
      {
         return _robotNum;
      }
      
      internal function get weaponMc() : MovieClip
      {
         return _weaponMc;
      }
      
      internal function get velocity() : Number
      {
         return _velocity;
      }
      
      protected function setRobotMc(param1:int, param2:String = "_Down") : void
      {
         var _loc3_:String = null;
         var _loc4_:Class = null;
         var _loc5_:MovieClip = null;
         _robotDirect = param2;
         if(_mc != null)
         {
            _container.removeChild(_mc);
         }
         _mc = null;
         _loc3_ = String("_r" + param1 + _vehicle + param2);
         _loc4_ = getDefinitionByName(_loc3_) as Class;
         _loc5_ = MovieClip(new _loc4_());
         _mc = _loc5_;
         _container.addChild(_mc);
         _mc.stop();
         setFootMc();
         if(_vehicle == "")
         {
            if(_weapon != null && param2 != "_Dead")
            {
               setWeaponMc(_weapon);
            }
            if(_nombrilContainer.numChildren != 0)
            {
               _container.addChild(_nombrilContainer);
            }
         }
      }
      
      internal function set weaponPlay(param1:MovieClip) : void
      {
         _weaponPlay = param1;
      }
      
      public function get player() : Player
      {
         return _player;
      }
      
      internal function get ifInSand() : Boolean
      {
         return _ifInSand;
      }
      
      protected function addBomb() : void
      {
         var _loc1_:Bomb = null;
         if(_bombNum < _allowBomb)
         {
            if(_map.ifNull(xGrid,yGrid))
            {
               _loc1_ = new Bomb(_game,this);
               _bombArr.push(_loc1_);
               var _loc3_:int = int(_bombNum + 1);
               _bombNum = _loc3_;
            }
         }
      }
      
      internal function get pointSpeed() : Point
      {
         return _speed;
      }
      
      public function deleteBomb(param1:Bomb) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _bombArr.length)
         {
            if(_bombArr[_loc2_] == param1)
            {
               _bombArr[_loc2_] = null;
               _bombArr.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function get robotDirect() : String
      {
         return _robotDirect;
      }
      
      protected function clearEngineArr() : void
      {
         _engineArr.splice(0);
         _inEngineArr.splice(0);
      }
      
      public function get nombrilContainer() : Sprite
      {
         return _nombrilContainer;
      }
      
      internal function setItemMc() : void
      {
      }
      
      protected function init() : void
      {
         _hitMove = new HitMove(this,_game);
         _speed = new Point(0,0);
         _bombPow = 1;
         _bombNum = 0;
         _footMcNum = 1;
         _allowBomb = 1;
         _robotDirect = "_Down";
         _vehicle = "";
         _state = "alive";
         _resistance = _map.getResistance(_player.robotPos[0],_player.robotPos[1]);
         _robotVelocity = 1.5;
         _velocity = _robotVelocity;
         _movArr = new Array();
         _bombArr = new Array();
         _propArr = new Array();
         _weaponPropArr = new Array();
         _coinArr = _player.coinArr;
         _movFunc = new Array();
         _drawSubs = new Function();
         _bombHandleSurrogate = addBomb;
         _mainEngineArr = new Array(eatPropHandle,resetMainContainer);
         _engineArr = new Array(transmittalHandle,springBoardHandle,quickSandHandle,iceFaceHandle);
         _inEngineArr = new Array();
         _mainContainer = _game.getDisArr(yGrid).getChildAt(3) as Sprite;
         _itemMc = new Sprite();
         _nombrilContainer = new Sprite();
         setRobotMc(_robotNum);
         _container.addChild(_itemMc);
         addEventListener("_Left",turnHandle);
         addEventListener("_Right",turnHandle);
         addEventListener("_Up",turnHandle);
         addEventListener("_Down",turnHandle);
         addEventListener("_Bomb",bombHandle);
         _movFunc[0] = moveStop;
         _stopMcSurrogate = normalStopHandle;
         _game.control.addMovFunc(_movFunc);
         _game.control.addEngine(robotEngine);
         this.ifBurst = false;
         _inEngineArr.push(setInvincibility);
      }
      
      protected function normalStopHandle() : void
      {
         _mc.stop();
         if(_weapon != null)
         {
            _weaponMc.stop();
         }
      }
      
      private function setInvincibility() : void
      {
         if(_nvincibilityTimeCount > 80)
         {
            this.ifBurst = true;
            _mc.alpha = 1;
            _nvincibilityTimeCount = 0;
            _inEngineArr.splice(_inEngineArr.lastIndexOf(setInvincibility),1);
         }
         else
         {
            var _loc2_:int = int(_nvincibilityTimeCount + 1);
            _nvincibilityTimeCount = _loc2_;
            if(_nvincibilityTimeCount % 2 == 0)
            {
               if(_mc.alpha > 0.9)
               {
                  _mc.alpha -= 0.4;
               }
               else
               {
                  _mc.alpha += 0.4;
               }
            }
         }
      }
      
      protected function turnHandle(param1:Event) : void
      {
         var _loc2_:String = null;
         _loc2_ = String(param1.type);
         setRobotMc(_robotNum,_loc2_);
         _mc.play();
         if(_weaponMc != null)
         {
            _weaponMc.play();
         }
      }
      
      internal function robotUnPause() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_stageFunc != null)
         {
            _weaponPlay.play();
            if(_itemMc.numChildren != 0)
            {
               MovieClip(_itemMc.getChildAt(0)).play();
            }
         }
         else
         {
            renewStage();
            _mc.play();
            _loc1_ = 0;
            while(_loc1_ < _container.numChildren)
            {
               if(_container.getChildAt(_loc1_) as MovieClip)
               {
                  MovieClip(_container.getChildAt(_loc1_)).play();
               }
               else if(_container.getChildAt(_loc1_) as Sprite)
               {
                  if(Sprite(_container.getChildAt(_loc1_)).numChildren != 0)
                  {
                     _loc2_ = 0;
                     while(_loc2_ < Sprite(_container.getChildAt(_loc1_)).numChildren)
                     {
                        if(Sprite(_container.getChildAt(_loc1_)).getChildAt(_loc2_) as MovieClip)
                        {
                           MovieClip(Sprite(_container.getChildAt(_loc1_)).getChildAt(_loc2_)).play();
                        }
                        _loc2_++;
                     }
                  }
               }
               _loc1_++;
            }
         }
      }
      
      protected function eatPropHandle() : void
      {
         if(_map.getProp(xGrid,yGrid) as AbstractProp)
         {
            if(_map.getProp(xGrid,yGrid) as AbstractWeapon)
            {
               if(_vehicle != "")
               {
                  _weaponDelay = _map.getProp(xGrid,yGrid) as AbstractWeapon;
               }
               else
               {
                  _map.getProp(xGrid,yGrid).changeStage(this);
               }
            }
            else if(_map.getProp(xGrid,yGrid) as Vehicle)
            {
               if(_weaponObj != null && _vehicle == "")
               {
                  _weaponDelay = _weaponObj;
                  initWeapon();
                  _map.getProp(xGrid,yGrid).changeStage(this);
               }
               else
               {
                  _map.getProp(xGrid,yGrid).changeStage(this);
               }
            }
            else
            {
               _map.getProp(xGrid,yGrid).changeStage(this);
            }
            try
            {
               _map.getProp(xGrid,yGrid).eatProp();
            }
            catch(e:Error)
            {
               trace("进行 删除道具显示操作时 出错...");
               trace("当前位置: " + xGrid + " , " + yGrid);
               trace("出错的道具是否为金币: " + (_map.getProp(xGrid,yGrid) as CoinProp));
               trace(" ");
            }
            _game.soundManager.creatSound("eatProp");
         }
      }
      
      internal function set state(param1:String) : void
      {
         _state = param1;
      }
      
      internal function set bombHandleSurrogate(param1:Function) : void
      {
         _bombHandleSurrogate = param1;
      }
      
      internal function upAfoul(param1:Number) : void
      {
         _hitMove.upAfoul(param1);
      }
      
      internal function deleNombrilDis() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _container.numChildren)
         {
            if(_container.getChildAt(_loc1_) == _nombrilContainer)
            {
               _container.removeChild(_nombrilContainer);
            }
            _loc1_++;
         }
      }
      
      public function get vehicle() : String
      {
         return _vehicle;
      }
      
      internal function set stopMcSurrogate(param1:Function) : void
      {
         _stopMcSurrogate = param1;
      }
      
      public function set allowBomb(param1:int) : void
      {
         _allowBomb += param1;
         _player.bombData = _allowBomb;
      }
      
      internal function ifDead() : Boolean
      {
         if(_ifBurst && _state != "dead")
         {
            if(_vehicle == "")
            {
               if(nombrilObj == null)
               {
                  _movFunc[0] = nullFuc;
                  dead();
                  return true;
               }
               _game.soundManager.creatSound("useNombril");
               nombrilObj.addUseNum();
            }
            else
            {
               outOfControl();
               _mc.gotoAndPlay("dead");
               _inEngineArr.push(countVehicle);
            }
            this.ifBurst = false;
            _inEngineArr.push(setInvincibility);
         }
         return false;
      }
      
      public function get inEngineArr() : Array
      {
         return _inEngineArr;
      }
      
      public function set bombNum(param1:int) : void
      {
         _bombNum = param1;
      }
      
      internal function get funcDelay() : Function
      {
         return _funcDelay;
      }
      
      internal function set pointSpeed(param1:Point) : void
      {
         _speed = param1;
      }
      
      private function countVehicle() : void
      {
         if(_mc.currentFrame == _mc.totalFrames)
         {
            vehicleEnd();
            movFunc = moveStop;
            _command.startListener();
            _inEngineArr.splice(_inEngineArr.indexOf(countVehicle),1);
         }
      }
      
      public function get weaponObj() : AbstractWeapon
      {
         return _weaponObj;
      }
      
      internal function addLife() : void
      {
      }
      
      internal function leftAfoul(param1:Number) : void
      {
         _hitMove.leftAfoul(param1);
      }
      
      internal function initWeapon() : void
      {
         if(_weaponMc != null)
         {
            _weaponMc.parent.removeChild(_weaponMc);
         }
         if(_weaponObj != null)
         {
            _weaponObj.weaponTimesMc.parent.removeChild(_weaponObj.weaponTimesMc);
         }
         _weaponMc = null;
         _weapon = null;
         _weaponObj = null;
         initBombHandle();
         if(_baseWeapon != null)
         {
            _baseWeapon.changeStage(this);
         }
      }
      
      internal function get command() : Dominate
      {
         return _command;
      }
      
      internal function robotEngine() : void
      {
         var _loc1_:Function = null;
         if(_map.getFire(xGrid,yGrid) && _ifBurst)
         {
            ifDead();
         }
         else
         {
            for each(_loc1_ in _mainEngineArr)
            {
               _loc1_();
            }
            for each(_loc1_ in _engineArr)
            {
               _loc1_();
            }
            for each(_loc1_ in _inEngineArr)
            {
               _loc1_();
            }
         }
         robotPos();
      }
      
      internal function setWeaponMc(param1:String) : void
      {
         var className:String = null;
         var ClassReference:Class = null;
         var weaponMc:MovieClip = null;
         var hand:MovieClip = null;
         var weapon:String = param1;
         if(_weaponMc != null)
         {
            _weaponMc.parent.removeChild(_weaponMc);
            _weaponMc = null;
            _weapon = null;
         }
         _weapon = weapon;
         className = String(weapon + _robotDirect);
         ClassReference = getDefinitionByName(className) as Class;
         weaponMc = MovieClip(new ClassReference());
         hand = _mc.getChildByName("hand") as MovieClip;
         _weaponMc = weaponMc;
         if(_weapon == "shotgun" || _weapon == "lasergun" || _weapon == "thrower")
         {
            if(_robotDirect == "_Left")
            {
               _container.addChildAt(_weaponMc,0);
            }
            else
            {
               _container.addChild(_weaponMc);
            }
         }
         else if(_robotDirect == "_Up" || _robotDirect == "_Left")
         {
            _container.addChildAt(_weaponMc,0);
         }
         else
         {
            _container.addChild(_weaponMc);
         }
         _weaponMc.gotoAndPlay(_mc.currentFrame);
         _weaponMc.x = hand.x;
         _weaponMc.y = hand.y;
         try
         {
            _container.addChild(_weaponObj.weaponTimesMc);
         }
         catch(error:Error)
         {
         }
      }
      
      protected function drawFloor() : void
      {
         _map.drawFloor(xGrid,yGrid,_gridWid,_floorCol,_game.floorContainer,_player);
      }
      
      public function set movArr(param1:Array) : void
      {
         _movArr = param1;
      }
      
      internal function get robotVelocity() : Number
      {
         return _robotVelocity;
      }
      
      protected function bombHandle(param1:Event) : void
      {
         _bombHandleSurrogate();
      }
      
      internal function moveStop() : void
      {
         _speed.x *= _resistance;
         _speed.y *= _resistance;
         if(_speed.x > 0.1)
         {
            _hitMove.rightAfoul(_speed.x);
         }
         else if(_speed.x < -0.1)
         {
            _hitMove.leftAfoul(_speed.x);
         }
         else if(_speed.y > 0.1)
         {
            _hitMove.downAfoul(_speed.y);
         }
         else if(_speed.y < -0.1)
         {
            _hitMove.upAfoul(_speed.y);
         }
         _stopMcSurrogate();
      }
      
      internal function addControl() : void
      {
         _command.startListener();
      }
      
      public function get bombNum() : int
      {
         return _bombNum;
      }
      
      internal function moveLeft() : void
      {
         _speed.x -= _velocity * (1 / _resistance);
         _speed.x *= _resistance;
         _speed.y *= _resistance;
         _speed.y = 0;
         leftAfoul(_speed.x);
      }
      
      internal function set mcFilter(param1:InvincibilityProp) : void
      {
         _mcFilter = param1;
      }
      
      public function get allowBomb() : int
      {
         return _allowBomb;
      }
      
      protected function robotPos() : void
      {
         if(_currentX != xGrid || _currentY != yGrid)
         {
            _map.setRobot(xGrid,yGrid,this);
            _map.deleRobot(_currentX,_currentY,this);
            _drawSubs();
            _currentX = xGrid;
            _currentY = yGrid;
            _ifInSand = false;
         }
      }
      
      public function set engineArr(param1:Array) : void
      {
         _engineArr = param1;
      }
      
      internal function downAfoul(param1:Number) : void
      {
         _hitMove.downAfoul(param1);
      }
      
      internal function set ifInSand(param1:Boolean) : void
      {
         _ifInSand = param1;
      }
      
      internal function get weaponPlay() : MovieClip
      {
         return _weaponPlay;
      }
      
      internal function setFootMc() : void
      {
         try
         {
            _rightFootMc = _mc.getChildByName("rightfoot") as MovieClip;
            _rightFootMc.gotoAndStop(_footMcNum);
            _leftFootMc = _mc.getChildByName("leftfoot") as MovieClip;
            _leftFootMc.gotoAndStop(_footMcNum);
         }
         catch(error:Error)
         {
         }
      }
      
      protected function quickSandHandle() : void
      {
         if(_map.getQuickSand(xGrid,yGrid) as QuickSand)
         {
            if(!ifInSand)
            {
               if(_command as Person)
               {
                  _map.getQuickSand(xGrid,yGrid).aimSand.lightMc.gotoAndPlay("open");
               }
               _mc.gotoAndStop(1);
               if(_weaponMc != null)
               {
                  _weaponMc.stop();
               }
               _map.deleRobot(_currentX,_currentY,this);
               _currentX = xGrid;
               _currentY = yGrid;
               ifInSand = true;
               outOfControl();
               if(this.mcFilter != null)
               {
                  mcFilter.pauseInvincibilityEffect();
               }
               engineArr.push(goInQuickSand);
               _ifTransfer = true;
            }
         }
      }
      
      internal function robotPause() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _mc.stop();
         _loc1_ = 0;
         while(_loc1_ < _container.numChildren)
         {
            if(_container.getChildAt(_loc1_) as MovieClip)
            {
               MovieClip(_container.getChildAt(_loc1_)).stop();
            }
            else if(_container.getChildAt(_loc1_) as Sprite)
            {
               if(Sprite(_container.getChildAt(_loc1_)).numChildren != 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < Sprite(_container.getChildAt(_loc1_)).numChildren)
                  {
                     if(Sprite(_container.getChildAt(_loc1_)).getChildAt(_loc2_) as MovieClip)
                     {
                        MovieClip(Sprite(_container.getChildAt(_loc1_)).getChildAt(_loc2_)).stop();
                     }
                     _loc2_++;
                  }
               }
            }
            _loc1_++;
         }
         if(_stageFunc == null)
         {
            clearMovStage();
            _command.pauseControl();
         }
      }
      
      public function set floorCol(param1:uint) : void
      {
         _floorCol = param1;
         _drawSubs = drawFloor;
         _map.drawFloor(xGrid,yGrid,_gridWid,_floorCol,_game.floorContainer,_player);
      }
      
      private function clearMovStage() : void
      {
         _movArr = new Array();
         _funcDelay = movFunc;
         movFunc = nullFuc;
      }
      
      protected function resetMainContainer() : void
      {
         if(_currentRow != yGrid)
         {
            _currentRow = yGrid;
            _mainContainer = _game.getDisArr(yGrid).getChildAt(3) as Sprite;
            _mainContainer.addChild(_container);
         }
      }
      
      internal function gloveHandle(param1:int, param2:int) : void
      {
         // arremesso primeiro: se houver bloco depois da bomba ela voa; senão, chuta
         if(throwFn != null)
         {
            throwFn(param1,param2);
         }
         if(kickFn != null)
         {
            kickFn(param1,param2);
         }
      }
      
      internal function set propDelay(param1:AbstractProp) : void
      {
         _propDelay = param1;
      }
      
      internal function set velocity(param1:Number) : void
      {
         _velocity = param1;
      }
      
      public function set player(param1:Player) : void
      {
         _player = param1;
      }
      
      internal function get mc() : MovieClip
      {
         return _mc;
      }
      
      public function killSelf() : void
      {
         _player.killSelfHandle();
      }
      
      internal function changeRobotMc(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:Class = null;
         var _loc4_:MovieClip = null;
         if(_state != "dead")
         {
            if(_mc != null)
            {
               _mc.parent.removeChild(_mc);
            }
            _mc = null;
            _loc2_ = String("_r" + _robotNum + robotDirect + param1);
            _loc3_ = getDefinitionByName(_loc2_) as Class;
            _loc4_ = MovieClip(new _loc3_());
            _mc = _loc4_;
            _container.addChild(_mc);
            if(_weaponMc != null && robotDirect != "_Dead")
            {
               _container.removeChild(weaponMc);
            }
         }
      }
      
      protected function spitProp() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:AbstractWeapon = null;
         _loc1_ = 0;
         while(_loc1_ < _propArr.length)
         {
            _loc3_ = _propArr[_loc1_].containerMove(this.xPos,this.yPos);
            if(_loc3_.length == 0)
            {
            }
            _loc1_++;
         }
         _loc2_ = Math.floor(_coinArr.length / 2);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc3_ = _coinArr[_loc1_].containerMove(this.xPos,this.yPos);
            if(_loc3_.length != 0)
            {
               _coinArr[_loc1_].restartSetGlint();
               _coinArr.splice(_loc1_,1);
               _player.coinArr = _coinArr;
               --_player.coinNum;
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(weaponPropArr.length != 0)
            {
               _loc4_ = weaponPropArr[Math.floor(Math.random() * weaponPropArr.length)];
               _loc4_.initUseNum();
               weaponPropArr.splice(weaponPropArr.indexOf(_loc4_),1);
               _loc3_ = _loc4_.containerMove(this.xPos,this.yPos);
               if(_loc3_.length == 0)
               {
               }
            }
            _loc1_++;
         }
      }
      
      public function get floorCol() : uint
      {
         return _floorCol;
      }
      
      internal function initStage() : void
      {
         _vehicle = "";
         reRobotMc();
         _stopMcSurrogate = normalStopHandle;
         _hitMove.fixedHitArr = new Array(new Array(Bomb),new Array(Box,false),new Array(Tramcar),new Array(Box,true));
         _engineArr = new Array(transmittalHandle,springBoardHandle,quickSandHandle,iceFaceHandle);
         _hitMove.deleHitHandleArr();
         _velocity = _robotVelocity;
      }
      
      protected function iceFaceHandle() : void
      {
         if(_currentX != xGrid || _currentY != yGrid)
         {
            _resistance = _map.getResistance(xGrid,yGrid);
         }
      }
      
      internal function reRobotMc() : void
      {
         setRobotMc(_robotNum,_robotDirect);
      }
      
      protected function transmittalHandle() : void
      {
         if(_map.getTransmittal(xGrid,yGrid))
         {
            _map.getTransmittal(xGrid,yGrid).robotTrans(this);
            _ifTrans = true;
         }
         else if(!_map.getTransmittal(xGrid,yGrid) && _ifTrans)
         {
            _transSpeed = new Point(0,0);
            _ifTrans = false;
         }
      }
      
      internal function get movFunc() : Function
      {
         return _movFunc[0];
      }
      
      public function outOfControl() : void
      {
         _movArr = new Array();
         movFunc = nullFuc;
         _command.pasueListener();
      }
      
      internal function get propArr() : Array
      {
         return _propArr;
      }
      
      internal function set movFunc(param1:Function) : void
      {
         _movFunc[0] = param1;
      }
   }
}

