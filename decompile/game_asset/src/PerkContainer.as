package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1929")]
   public dynamic class PerkContainer extends MovieClip
   {
      
      public var mc_container:GearWorking;
      
      public var tf_duration:TextField;
      
      public function PerkContainer()
      {
         super();
         addFrameScript(0,frame1,88,frame89);
      }
      
      internal function frame89() : *
      {
         gotoAndPlay("working");
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

