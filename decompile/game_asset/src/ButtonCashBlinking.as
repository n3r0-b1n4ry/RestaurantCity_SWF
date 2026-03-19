package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1709")]
   public dynamic class ButtonCashBlinking extends MovieClip
   {
      
      public function ButtonCashBlinking()
      {
         super();
         addFrameScript(1,frame2,18,frame19);
      }
      
      internal function frame19() : *
      {
         gotoAndPlay("on");
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

