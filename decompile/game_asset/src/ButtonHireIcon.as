package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2102")]
   public dynamic class ButtonHireIcon extends MovieClip
   {
      
      public var tf_text:TextField;
      
      public function ButtonHireIcon()
      {
         super();
         addFrameScript(0,frame1,17,frame18);
      }
      
      internal function frame18() : *
      {
         gotoAndPlay("on");
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

