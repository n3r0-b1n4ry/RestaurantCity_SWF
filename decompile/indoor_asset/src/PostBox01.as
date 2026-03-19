package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2241")]
   public dynamic class PostBox01 extends MovieClip
   {
      
      public function PostBox01()
      {
         super();
         addFrameScript(1,frame2,3,frame4);
      }
      
      internal function frame4() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

