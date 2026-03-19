package com.playfish.games.cooking
{
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.utils.*;
   
   public class Preloader extends Sprite
   {
      
      private static const STAGE_WIDTH:int = 760;
      
      private static const STAGE_HEIGHT:int = 600;
      
      private static const DEFAULT_ENGINE_NAME:String = "game.swf";
      
      private var engine:Object;
      
      private var engineLoaderInfo:LoaderInfo;
      
      private var loadingBarStartFrame:int;
      
      private var resHandler:ResourceHandler;
      
      private const LOADER_VERSION:String = "1.0.2";
      
      private const STATE_LOADING:int = 1;
      
      private var state:int = 0;
      
      private var scene:MovieClip;
      
      private var preloaderAssetLoaderInfo:LoaderInfo;
      
      private const STATE_INIT:int = 2;
      
      private const STATE_ERROR:int = 4;
      
      private const STATE_END:int = 3;
      
      private const STATE_START:int = 0;
      
      public function Preloader()
      {
         super();
         var _loc1_:Object = root.loaderInfo.parameters;
         var _loc2_:String = _loc1_["pf_res_config"];
         if(_loc2_ == null)
         {
            _loc2_ = "resconfig.xml";
         }
         var _loc3_:String = _loc1_["pf_network"];
         if(_loc3_ == null)
         {
            _loc3_ = "facebook";
         }
         resHandler = new ResourceHandler(_loc2_,_loc3_);
         resHandler.addEventListener(Event.COMPLETE,onResHandlerComplete);
         resHandler.addEventListener(IOErrorEvent.IO_ERROR,onResHandlerError);
      }
      
      private function onEngineLoadError(param1:Event) : void
      {
         trace("onEngineLoadError" + param1.toString());
      }
      
      public function tick(param1:Event) : void
      {
         var totalBytes:int = 0;
         var loadedBytes:int = 0;
         var loadingPercentage:int = 0;
         var newFrame:int = 0;
         var e:Event = param1;
         try
         {
            if(state == STATE_START)
            {
               if(scene.currentLabel == "loading")
               {
                  loadingBarStartFrame = scene.currentFrame;
                  scene.stop();
                  state = STATE_LOADING;
               }
            }
            else if(state == STATE_LOADING)
            {
               if(Boolean(engine) && Boolean(engine.hasLoadingStarted()))
               {
                  if(engine.isLoadingComplete())
                  {
                     state = STATE_INIT;
                     scene.gotoAndStop(loadingBarStartFrame + 100);
                     scene.gotoAndPlay("complete");
                  }
                  else
                  {
                     totalBytes = engineLoaderInfo.bytesTotal + engine.getTotalLoadingBytes();
                     loadedBytes = engineLoaderInfo.bytesLoaded + engine.getLoadedBytes();
                     loadingPercentage = Math.floor(loadedBytes / totalBytes * 100);
                     newFrame = loadingBarStartFrame + loadingPercentage;
                     if(scene.currentFrame != newFrame)
                     {
                        scene.gotoAndStop(newFrame);
                     }
                  }
               }
            }
            else if(state == STATE_INIT)
            {
               if(scene.currentLabel == "init")
               {
                  scene.stop();
                  state = -1;
               }
            }
            else if(state == STATE_END)
            {
               if(scene.currentLabel != "init_complete")
               {
                  scene.gotoAndStop(loadingBarStartFrame + 100);
                  scene.gotoAndPlay("init_complete");
               }
               if(scene.currentFrame == scene.totalFrames)
               {
                  state = -1;
                  removeEventListener(Event.ENTER_FRAME,tick);
                  stage.removeEventListener(KeyboardEvent.KEY_DOWN,keyDownListener);
                  removeChild(scene);
                  scene = null;
                  engine.visible = true;
                  engine.dispatchEvent(new Event("preload_complete"));
                  engine = null;
               }
            }
            if(scene.wave != null)
            {
               scene.wave.nextFrame();
               if(scene.wave.currentFrame >= scene.wave.totalFrames)
               {
                  scene.wave.gotoAndStop(1);
               }
            }
         }
         catch(e:Error)
         {
            trace("tick " + e.toString());
         }
      }
      
      private function onEngineLoaded(param1:Event) : void
      {
         engine = engineLoaderInfo.content;
         engine.resHandler = this.resHandler;
         engine.addEventListener("init_complete",onInitComplete);
         addChild(DisplayObject(engine));
         engine.visible = false;
      }
      
      private function onResHandlerComplete(param1:Event) : void
      {
         var _loc2_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         var _loc3_:Loader = new Loader();
         preloaderAssetLoaderInfo = _loc3_.contentLoaderInfo;
         preloaderAssetLoaderInfo.addEventListener(Event.COMPLETE,onPreloaderAssetLoaded);
         preloaderAssetLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,onPreloaderAssetLoadError);
         _loc3_.load(new URLRequest(resHandler.getResUrl("preloader_asset")),_loc2_);
         var _loc4_:String = resHandler.getResUrl("game.swf");
         if(_loc4_ == null)
         {
            _loc4_ = DEFAULT_ENGINE_NAME;
         }
         var _loc5_:Loader = new Loader();
         engineLoaderInfo = _loc5_.contentLoaderInfo;
         engineLoaderInfo.addEventListener(Event.COMPLETE,onEngineLoaded,false,0,true);
         engineLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,onEngineLoadError,false,0,true);
         _loc5_.load(new URLRequest(_loc4_),_loc2_);
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = Class(getDefinitionByName(param1));
         return new _loc2_();
      }
      
      private function onInitComplete(param1:Event) : void
      {
         state = STATE_END;
      }
      
      private function onPreloaderAssetLoadError(param1:Event) : void
      {
         trace("onPreloaderAssetLoadError" + param1.toString());
      }
      
      private function keyDownListener(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 32)
         {
            if(scene.version.text.length == 0)
            {
               scene.version.text = "Loader: " + LOADER_VERSION;
            }
            else
            {
               scene.version.text = "";
            }
         }
      }
      
      private function onPreloaderAssetLoaded(param1:Event) : void
      {
         scene = getMovieClip("PreloadingScene");
         scene.x = STAGE_WIDTH / 2;
         scene.y = STAGE_HEIGHT / 2;
         addChild(scene);
         var _loc2_:Loader = new Loader();
         _loc2_.load(new URLRequest(resHandler.getResUrl("preloader_marketing_image")));
         scene.mc_marketing.addChild(_loc2_);
         scene.wave.stop();
         addEventListener(Event.ENTER_FRAME,tick);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyDownListener);
      }
      
      private function onResHandlerError(param1:IOErrorEvent) : void
      {
         trace("onResHandlerError" + param1.toString());
      }
   }
}

