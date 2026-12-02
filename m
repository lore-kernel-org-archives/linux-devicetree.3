Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220563;
	b=Oe9BxVsbiH3LlgwNGIUhgJAS9/j/Rb7LBWTQB1hpK6uCT8fpX9EYUPg383cUxza6YSoM
	 QYkb/oPPUxZmpI/FRvt4QcP4Ymu7jL9FM5ncDy/vfYXUt0wYYD5gBOmXL7+7eWdPEpdoc
	 bGHFxQpn82vbG6WhmPSCDGYuHuKLP9ev51hsgHfPjgiEYX+e/VWEYtfHjExQbEb791mGG
	 +1plyUw1y1DgFFAec1NP98561JaipHpN2Y9RtgyMGc1WD1sS9/ao3qs25/iDwvdFimsGd
	 slTyMFuqYrdCi+FKBN79BpqEb54N55teazwV8jgaNSI9fGf6ExVymCgIV34UwDJpFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bwazyYwdlbJ2D6/yT0MHyap+Hes50pcTmyBUZY6MiZE=;
	b=qi185pRI4P7hTWRsT6CF+w7hVa5oXZcju95k5DUFjXnWzz/b/tfr3TH4gxvEyvl57aMa
	 dUD+mCkaIeriBbYEEbG0QqFa3q9m6doK2e7jlImjefGEhMpfz2+7doUhTaPNXSymoOesD
	 Pt7KNzormjLplD1cnNPgX94jR567QZq8kLrZaSTTaBsmmKS5exx2HFyYrgrcT0GN0Retm
	 y3vZMsUklobQF8Pa3Z/JEtquiefrq5H39poxnhpmCUANypPNCrZxzNluFRkEffp0etMy7
	 Ak/BURA8SXIYAFUwBgWtxX2rjnpgahZmROhunTcjoTdPfma3s2zN7Zpzf/wCVDjWPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzOvdxVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 84F09606A322;
	Wed,  2 Dec 2026 14:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzOvdxVw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 666C91F00896;
	Wed,  2 Dec 2026 14:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220563;
	bh=bwazyYwdlbJ2D6/yT0MHyap+Hes50pcTmyBUZY6MiZE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mzOvdxVweIlYg8ju6ujnPQ2KYJkdVKeHKamL5IwQala/i2MngW4eDctrhxECJPSFH
	 bQHF+fVgyZ6X8+JjAWme3vX/VtWvJ/y5zX4RnZ+oioEhWpEKaG/H28mdsGukd1WlID
	 Gm6aHHTtrER596/B/TSGkYeJR5IMdZ9+IkPp5tyoqBBTuLEKUs85aDiUGjjesOmg/W
	 G1wFRcapRGtzNsw5Qt5JvAmmC9GwnIpZ/IgNRa8CVzPYbU5LMSJtWOJj33PNkYK/U2
	 dZlIwJASUw4rDsJjxT33ozEPZHe4h+/cfOINVDPhdqis+bBH6r3wwFu1oUZS5PQBQT
	 5K0WPV/ncHpeQ==
Date: Wed, 2 Dec 2026 15:09:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: llcc: add configuration for Seca
Message-ID: <poldsq2yaml6ymg62ds7c2v65xqojd32g2tq2ovph24uobvgp5@s5cc372agsau>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
 <ec9a35e4-3751-4583-a9ec-685804a49556@oss.qualcomm.com>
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
In-Reply-To: <ec9a35e4-3751-4583-a9ec-685804a49556@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 12:01:48PM +0100, Konrad Dybcio wrote:
> On 11/30/26 4:25 PM, Bartosz Golaszewski wrote:
> > The LLCC on Qualcomm Seca is v6.1 with eight banks of twelve ways. Add
> > its own slice table as none of the existing ones can be reused.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +static const struct qcom_llcc_config seca_cfg[] = {
> > +	{
> > +		.sct_data	= seca_data,
> > +		.size		= ARRAY_SIZE(seca_data),
> > +		.reg_offset	= llcc_v6_reg_offset,
> > +		.num_banks	= 8,
> > +		.no_edac	= true,
> 
> Please make a follow-up patch wiring up the other irq register
> which seca needs for error reporting
>

Will do, thanks!

Bartosz

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
