package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2093")]
   public dynamic class Status extends MovieClip
   {
      
      public function Status()
      {
         super();
         addFrameScript(34,frame35,60,frame61,75,frame76);
      }
      
      internal function frame76() : *
      {
         gotoAndPlay("10happy");
      }
      
      internal function frame35() : *
      {
         gotoAndPlay("50happy");
      }
      
      internal function frame61() : *
      {
         gotoAndPlay("25happy");
      }
   }
}

