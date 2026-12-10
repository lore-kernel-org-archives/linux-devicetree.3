Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895091;
	b=Ez9op/cPMtQ1xSeSWUP8fMAnS0vbEOnV6JhSxuqmsjk/aMlAh8cKUnIssXLtskRDgGnJ
	 06lyJVQItTM7sUuCgcBPCxMku4U1cWRzcEeH8gUCL7sJeNjotxjDYoDSMlNalu0lnKH2R
	 bVthQASQcs9WLbuZuuYnrtnNseNnh7Ir46CUnZrNfMEvqGQukheVe9X5fhyR77e2IX0Xd
	 ZVo9OTdtAK684uGDwDqxVJwv3lDBsw693bMT6M6CYDP/dK1opogODxIR3nJhv2QuD4UQc
	 VMcjhi1mpl1x/x6zMmXNS5YjleLGHZweEYpU4e65Ga9TA7/aKBLxcVwRATWUVzJJ3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rpmvdWTkTfxCf0NLroymGyGN4HajAt920jiLNwNWixQ=;
	b=DGYlEjnlp397PHj7HxdvAOdRffOE8LeDbY2Ntod9lJlRfBy9t2peGM5U/73oabd2mrNM
	 zwXJrwiOy1BU73NIMEdDX960q5ewvV6mFxvPFlZq5Faq0gPhS71dwsWiArjuOEjOFGVYH
	 hwUJYKQsCpt9qoxhhD1OsPkEndk99i8BHaeLd6NGnajnsXDPlUvhWtVKDXL/LTm13EEgh
	 LZAZ/fMx221vc0JEsvDkeoE1FQEMpdYzDV1kdLJxKeZtJkUtiFdKEHdAq6WcXaF83j3Kk
	 WGmEs2AAO5lG6zDPPs4GyGzFkVm6nlUTxlP/2mq4LXUCz/LpIJQ0+ImbupgZ7pJP3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkBoVV8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C0C606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkBoVV8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE7B1F0092B;
	Thu, 10 Dec 2026 09:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895090;
	bh=rpmvdWTkTfxCf0NLroymGyGN4HajAt920jiLNwNWixQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EkBoVV8rs6JPoQ+/rRmclfX/VzqAOJm4JR6qz+g7g5uYxDMN/lKIoKtEahn9l/ZaR
	 8+HWpiPrUxIRciMXzFpM+d69yRm1Xmr3telqmza7FoQBH+ye/sidBhqUahIj4A98fH
	 xDdfXV17DNexwJQzhcu9563slrB7Oe02FOXpSs25L1s02ofvHmfMmfH/gJtaYwpp2g
	 YMCxEzgjWEogpj+xRDQzZHV6zyTxOAnBM3rN75r6Vdcdxic/L4RoLPchYvi6cpJ/8t
	 Bgqn7M+0ewMxk03v6P8VOyUwWy5EIDgRbZJ2paL7uacULdKQ9IInP6m3EMsIKQnAvF
	 3D1m2Rh0cXGOA==
Date: Thu, 10 Dec 2026 10:31:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 2/2] nvmem: rockchip-otp: Add support for RV1106
Message-ID: <20261210-pigeon-of-luxurious-performance-e58aac@quoll>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
 <20261203122416.682071-3-weihong.guan@gmail.com>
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
In-Reply-To: <20261203122416.682071-3-weihong.guan@gmail.com>

On Thu, Dec 03, 2026 at 12:24:12PM +0000, Weihong Guan wrote:
> The RV1106's OTP is read as the RK3568's: 16-bit words through the same
> user-mode sequence, 0x80 bytes, as in Rockchip's own driver for it. It
> only needs two more clocks, so add its data with its six clocks and the
> compatible. The RV1103 uses the same block and compatible.
> 
> Tested on a Luckfox Pico Plus (RV1103), the node as in the binding: the
> OTP reads "RV" 0x1103 at offset 0 and again at 0x68.
> 
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  drivers/nvmem/rockchip-otp.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
> index 7eb834516..43712b6f0 100644
> --- a/drivers/nvmem/rockchip-otp.c
> +++ b/drivers/nvmem/rockchip-otp.c
> @@ -387,6 +387,18 @@ static const struct rockchip_data rk3588_data = {
>  	.reg_read = rk3588_otp_read,
>  };
>  
> +static const char * const rv1106_otp_clocks[] = {
> +	"otp", "apb_pclk", "phy", "sbpi", "arb", "pmc",
> +};
> +
> +static const struct rockchip_data rv1106_data = {
> +	.size = 0x80,
> +	.word_size = sizeof(u16),
> +	.clks = rv1106_otp_clocks,
> +	.num_clks = ARRAY_SIZE(rv1106_otp_clocks),
> +	.reg_read = rk3568_otp_read,
> +};
> +
>  static const struct of_device_id rockchip_otp_match[] = {
>  	{
>  		.compatible = "rockchip,px30-otp",
> @@ -416,6 +428,10 @@ static const struct of_device_id rockchip_otp_match[] = {
>  		.compatible = "rockchip,rk3588-otp",
>  		.data = &rk3588_data,
>  	},
> +	{
> +		.compatible = "rockchip,rv1106-otp",

Undocumented compatible.

Best regards,
Krzysztof

