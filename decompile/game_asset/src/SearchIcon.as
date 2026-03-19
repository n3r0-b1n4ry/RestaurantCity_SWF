package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol852")]
   public dynamic class SearchIcon extends MovieClip
   {
      
      public function SearchIcon()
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

