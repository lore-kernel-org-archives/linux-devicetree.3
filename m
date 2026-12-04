Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416739;
	b=JzhEuhMezKsJ2jBC7GZvvmz7A8MjA2g6r0lc4mBtXgHDXDob9gptzMia6aiK7zVQVG1j
	 mFUmHrpG6hoGbFPFYab2xAXtJIj/iXLruPtQsDLzjMKL0hcpmIA7KNu+9tu82oBX/cdKZ
	 tDPIBCHuKqLhAUgJdCuVZ7vENbTbNqCY1GqzVUnSfM4wc+vJHcrWNjhNZbGi8zfK6s+2C
	 wdaRtV15XPTEQvMYV41G1r3wP9QR1vJ0gJewer8BFugSgwKzbZbwqRu6qRt/ulltWBXjB
	 XBYRhRs9sf5Jvxv3D/tVKdbEn578CpYkT/LXNAlyEkYO99X7gYw+1SEdx3HLxgHElsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cOrN7b0aO5L7js+hs8A4/07N+qjhJ8Ecoh2spVf9tFE=;
	b=de0ateiYGFLM10Mb6cYzw2m/BHMQ/tKIg6O3XnBjUycKsAJRphOb/S48gGePvSuTOd9x
	 AnGYSvPu7UWHZPYLsM2movQr6dcfEn9v/+o3ZYXHDwogsroIb96FUkas1NNGNSj56OWnr
	 C6o6V4eaDHMyd2MvB9u/eCvH3rV56j9IWDjbCpypau6icg4WqkyW5FZfrHkdng8mkcKf+
	 Vs28uE+MJ6azBchrDSnFZZpXyaOjpPm1yTfbRN2XN9m0MxdeP+uSm0ePN0TVZd02yNKtN
	 ib+FQq/ZXGd1TBPfto2Kko5Wd4w6ABle4CxMZ4FPjPmcSbhF9o35GG87BEva0Oi0MfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEGohiAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E812E606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEGohiAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433941F00936;
	Fri,  4 Dec 2026 20:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416738;
	bh=cOrN7b0aO5L7js+hs8A4/07N+qjhJ8Ecoh2spVf9tFE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VEGohiApi1XCieohrm1+Vx5o1HB3CBGsdRqqaNzV5t9MiZWoKlNine8Y/eM+ZrZq6
	 EpEOd4iG9adG4YJw8zW6r9zyaNweeCtmyqbvnkYM9amCAhzFnbAzyL6Ao5V1EdMQjg
	 EWD48QjlUUc/PR9lYEK4MOuaWpE3UPSm0Vbdc+mEiy4ge7kQfUHft7Oy+DyAqkQY9f
	 N3Kfg9xdnVN3pzOznCnETgRtP0ihVsMXkQad4cTM+HJuvGhNOjQ6WNGMLn7frucuoQ
	 H5jC7w1HJdllh7jChVvSsW2siyaGyXzrddBlBv4gZWGk9r4kzc3RAPJtvllYkbO5z/
	 RGRICJldWQF/A==
Date: Fri, 4 Dec 2026 14:38:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/2] dt-bindings: arm: cpus: Add Arm China STAR-MC1
Message-ID: <179641673535.1191808.1422921903600145029.robh@kernel.org>
References: <20261122093359.69352-1-gerard@teslabs.com>
 <20261122093359.69352-3-gerard@teslabs.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122093359.69352-3-gerard@teslabs.com>


On Sun, 22 Nov 2026 10:33:59 +0100, Gerard Marull-Paretas wrote:
> Document the compatible of the Arm China STAR-MC1 core, an Armv8-M
> Mainline core compatible with the Cortex-M33.
> 
> These schemas are now used by PebbleOS, which runs on the SiFli SF32LB52
> and SF32LB57 SoCs, built around STAR-MC1 cores.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
> 
> Notes:
>     Checked with dtschema 2026.9: the steps of dt_binding_check run by hand (host make too old), yamllint and dt-check-style --mode=strict.
> 
>  Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Applied, thanks!

