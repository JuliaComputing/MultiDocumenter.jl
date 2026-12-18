using MultiDocumenter: FlexSearch

@testset "page titles include the site name" begin
    for (title, expected) in [
            "Home · Foo.jl" => "Foo.jl · Home",
            "A · B · Foo.jl" => "Foo.jl · A · B",
            "Home" => "Home",
        ]
        index = FlexSearch.SearchIndex()
        mktemp() do path, io
            write(io, "<html><head><title>$(title)</title></head><body></body></html>")
            close(io)
            FlexSearch.add_to_index!(index, "/foo/stable", path)
        end
        @test only(index.documents).title == expected
    end
end
