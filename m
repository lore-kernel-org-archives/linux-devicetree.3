Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895072;
	b=oVJBJp5HFNYKrVQQxv2/R3efTmIQOP7j/DDPu5vuA6e7l6Lvdqv+jwqfupVYM6227Rxw
	 AJ1bYsowDaIhhOc+BRU18WO1Dyhr5cWc4REzyXU5fQPxbZYmnAAuvfWnYgpah/uEOs5Cq
	 M8ZWP0/RlSFM8MU0Eyur8w8y9qfQo4ebfP0gNvgZoxIz3FnNYLfnTEO+nF/vUbPCMSBiv
	 BktrGWO/wGghkZH46pDNR0J8BrTSw4Wcya0JQlyQm4SfHx6BmRSyD5sBN4tKkoISI6LaN
	 zpBhhM0XBi/FGYSp7R8zJONOmRPy3fVWxY94MKhmpIv/d5Qiobk8XD2MsHD6l4ACMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895072;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HjfvrAIQfE6aRD9nnBZ2FWEPYr80HRFLyVWT+n/1sMA=;
	b=h/6bq+s8GP9EhigiJ0I/rUBnuJm4nj991N1KnQEvkIUxTP8pFitDcpwf1cfK7Qcca88A
	 JABZibGdz8OXkEYajFZJZrdBt1f3HxhKAaC1pmbsDPcnw8Xns5UZN/ggeevgwTMG4TNLT
	 GcdT+zb5FVSwrgTPwVUxWWS5/XfepBvRy9Ufuz/FyvLwGKQ1pM+45+qmbke8dr5L+xLFx
	 Qhpfhu/HH64gZwyiSLq+RwT7s0xGRv4G+bhSgBRO5+p3HXORWXWRx48Z9J+Yp9JcIvDBn
	 0biSgwrtMtmOi2w1Jwjs5ASvmVYNmj7FjKumPXckidMUoLwjGqa1lJGB/lCp3mdWW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOhi7FO7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFABD606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOhi7FO7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D831F00936;
	Thu, 10 Dec 2026 09:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895071;
	bh=HjfvrAIQfE6aRD9nnBZ2FWEPYr80HRFLyVWT+n/1sMA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cOhi7FO7ytPNiGISz9xsp83yEQQX803VQpZ/g3FgbsIrqVBqKpyuwfZYPi3W+rHpT
	 zknSEI3Y2u0ehCZMYUZfbXbq4ahFZNk98P6l4p8W3tpH8tvkuAZ8iBcVYWOrsjDKg5
	 dhfkjiSE2YCzitEkoUGcpgV65oopXccFo7kSB4tGQmgM0r8tT84TGE/6zzRxrf8Kqg
	 FVRihuu8eP2itEzq5zi5OQKwcmzmW+T+sc/th3knm/44MW71ey6NvfCunYVouMVTyR
	 zlJ0RgkKqRMRTN1GxjB+Bl9z/loPaKeQWU6uJHjD2/SOgKY4VynXCxJLTw9uOFi0CZ
	 NsMvQpzsCL4/A==
Date: Thu, 10 Dec 2026 10:31:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Message-ID: <20261210-melodic-versed-centipede-fbdceb@quoll>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
 <20261203122416.682071-2-weihong.guan@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203122416.682071-2-weihong.guan@gmail.com>

On Thu, Dec 03, 2026 at 12:24:11PM +0000, Weihong Guan wrote:
> The RV1106 OTP controller works as the RK3568's, behind six clocks and
> six resets: the RK3568's four (otp, apb, phy, sbpi), the arbiter's
> the RK3588 also has (arb), and CLK_PMC_OTP / SRST_PMC_OTP (pmc), as
> Rockchip's own RV1106 device tree lists them. The RV1103 has the same
> block.
> 
> Allow up to six clocks and resets, and add the compatible with its
> clock and reset names.
> 
> Assisted-by: Claude:claude-opus-5.5

Drop.

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
>  1 file changed, 34 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> index 7e4d5e1c4..0db99a365 100644
> --- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> +++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> @@ -19,25 +19,26 @@ properties:
>        - rockchip,rk3568-otp
>        - rockchip,rk3576-otp
>        - rockchip,rk3588-otp
> +      - rockchip,rv1106-otp
>  
>    reg:
>      maxItems: 1
>  
>    clocks:
>      minItems: 3
> -    maxItems: 4
> +    maxItems: 6
>  
>    clock-names:
>      minItems: 3
> -    maxItems: 4
> +    maxItems: 6
>  
>    resets:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 6
>  
>    reset-names:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 6
>  
>  required:
>    - compatible
> @@ -174,6 +175,35 @@ allOf:
>              - const: apb
>              - const: arb
>  
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - rockchip,rv1106-otp

No such compatible...

> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +        clock-names:
> +          items:
> +            - const: otp
> +            - const: apb_pclk

That's apb, no? Why are you changing the names?


> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc
> +        resets:
> +          minItems: 6
> +        reset-names:
> +          items:
> +            - const: otp
> +            - const: apb
> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc
> +
>  unevaluatedProperties: false
>  
>  examples:
> -- 
> 2.47.3
> 
