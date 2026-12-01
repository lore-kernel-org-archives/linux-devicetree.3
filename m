Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133734;
	b=jwwr1w8IPHi1+D0Q8huwVC5Wo5F1O9zY6OO2TByeOeANIkL0Hd7/1z8b4LGJHnKhsQrY
	 L33Dc+WVbPac5yyG00+KuzIbs595ZoZfqO7PAsq3QGwHAaSJ4//MKUxlYCLNHNTp/8Wts
	 6gloHS4nZzBpFJyPsZ3cT4Lk7WEhK2KtgZ9jBmhMvkN47ztNBw8OItsuuEzfZRBQntHc7
	 6svXMknPeUXeLYzuz5MIUFXoknJG9+HUWzncVlhSFc/V76bkhLSnhvifsmF2fzfjKoW40
	 jeOR/INo52ziew7/Fca3vijXxPDaD4+d9Ukrhe87V9c5UUCGJ7zUQjqbo9On0Xcqqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133734;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0H4gc3Hz+PqIwqE2IdFqyrtjErrPq6mZExIWq5Qu0pw=;
	b=ebRbFQWRf1MOdgftFYYrhuGLW/mFK/jHEZ5YCq2o/ETf/OopAHrRPL+laCEwb8xr3Jn+
	 /210lltEVCZemBhLtQq3vdLvU/TDkfAExkihY0q8lseLsJy6M+l8hSuSU6s7Qqj98Uhv8
	 pzZ1qFzQubsclPk/++ckKG/q8NOq1H7q4UFEZXYSnyycEjI4o7Qy0C8MeC6DL/wfgzqce
	 fXzEirk32Xm8CZbTSO+rirppGgF45Dl+AR3Om0JKGfuwf69+N12keqe4hKtagMzx4LuOj
	 PqNIhVCKp97Q4V+Ar66pFEUsAmS9andMLT2nWYzmYUYpEFz5Tb/8rFc9fpau4wNNmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCrfIlXv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD5E606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCrfIlXv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A971F00899;
	Tue,  1 Dec 2026 14:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133733;
	bh=0H4gc3Hz+PqIwqE2IdFqyrtjErrPq6mZExIWq5Qu0pw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MCrfIlXvt7a08fsPgoxntksDPntJR9jsOyqXPipQUyqPN34GQzF/7HKUKYyWrkTtm
	 j+R9WuO16flaeIZ7zJhipMYVvKDWgAjOgxUmzCHKtxrIuWlBsUNhHw6xG6Pg+rUhg6
	 Rz1x7gIVg533ztzJucwGnNIK9i4GX3zjR7/zTVhiW5DBPzyFGa6FX8U69fFH/yz+6m
	 glsEMQ3Ui25olTp5oJjY0HQvdGv9jJDyEJ93I4oOV85WLQAKE4LYnHTS6PoNnBu9ZS
	 +cwZ2I1Eq5GDGKmVBwWfczMuKyh44rrViZDR8VRq4mYsa047JV+fXw+iWcTRLG7zPn
	 2zZwIwTm07DEw==
Message-ID: <cf1c4e1d-d9d8-4025-9d14-5e9684a92b94@kernel.org>
Date: Tue, 1 Dec 2026 14:02:10 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] nvmem: rockchip-otp: Add support for RK3506
To: Jonas Karlman <jonas@kwiboo.se>, Srinivas Kandagatla <srini@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261128221713.47445-1-jonas@kwiboo.se>
 <20261128221713.47445-3-jonas@kwiboo.se>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <20261128221713.47445-3-jonas@kwiboo.se>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/28/26 10:17 PM, Jonas Karlman wrote:
> Add support for the OTP controller in RK3506. The OTPC is similar to the
> OTP controller in RK3528, except that reading from the last 8 bytes,
> offset 120-127, fails ECC on RK3506.

That means they are not compatible are they?
But the binding patch says other wise.

Or is this a bug or errata?

--srini


> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
>  drivers/nvmem/rockchip-otp.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
> index 7eb834516ab4..3422017d391e 100644
> --- a/drivers/nvmem/rockchip-otp.c
> +++ b/drivers/nvmem/rockchip-otp.c
> @@ -345,6 +345,14 @@ static const char * const rk3528_otp_clocks[] = {
>  	"otp", "apb_pclk", "sbpi",
>  };
>  
> +static const struct rockchip_data rk3506_data = {
> +	.size = 0x78,
> +	.word_size = sizeof(u16),
> +	.clks = rk3528_otp_clocks,
> +	.num_clks = ARRAY_SIZE(rk3528_otp_clocks),
> +	.reg_read = rk3568_otp_read,
> +};
> +
>  static const struct rockchip_data rk3528_data = {
>  	.size = 0x80,
>  	.word_size = sizeof(u16),
> @@ -396,6 +404,10 @@ static const struct of_device_id rockchip_otp_match[] = {
>  		.compatible = "rockchip,rk3308-otp",
>  		.data = &px30_data,
>  	},
> +	{
> +		.compatible = "rockchip,rk3506-otp",
> +		.data = &rk3506_data,
> +	},
>  	{
>  		.compatible = "rockchip,rk3528-otp",
>  		.data = &rk3528_data,

