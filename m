Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002221;
	b=rJmqFQNL0pVjEQBRXUD/6yAlQ7CHata5MRbetD4U/46lljCoAgnOG5yCN4kyGNzdRu3q
	 HhbyVkYpHY2hxTs08xhUB4TillFAlmgIJC4utBPNuA+bGl2dtny8rdz2CTDsUB+8BxBOr
	 5fHnIeQiS/lIaUTvHHSdss4upCiFQ2UU/UHkX+Vqsz1ThGI5wTxrzKRR5ew89ycaFYr8Z
	 pEXHIUHPwTYSurEluSn1Q0jTRopYvAzoDrp915L0M7iCNnbJfSQLodb1xEOZHXt1N9XKW
	 +QhnKJjeTbi9m3mv7T1yKbCIbxtZOcQwmhG/L2BiRhxktZQJmMHaCyEUJOSb8A6A3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zk8TgQkdqiN8hnVL1L/ffACU0oImFQtOS/20vzZnl/s=;
	b=C/WEdMa9RQLvgpFC4Z8Mm1DEhNGFd2Azp4nxvoYIU9WhDWvSmDIGS2f8nIEcmY+iwMX5
	 z41fMdB5S12ryS0/Zfmf66kgGX97AL5ijjU55FO5bG5Yn/palcSHRP5sRucyn71lyVKLS
	 xVIekps9KacSnd9GCRMaEKF/0tOYSMMUOZsm6pOoJMu1XOM4IEvT0mW/Qu8A/oKiyiNWX
	 uPgEW/BNapQQotMUmz2wR8LVfKhZgSZSFulrRLtN5/f/ciNXBOTESei2rv4ckyDnRSgFw
	 MhhpBXDsOvyxvjdWrPRgJKRMjaYCA/E07yMQiTqFTzflpMEOcxg75hRRe1WyUT5lecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOlS4AZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 77873606A31A;
	Fri, 11 Dec 2026 15:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOlS4AZm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DD4981F01562;
	Fri, 11 Dec 2026 15:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002221;
	bh=Zk8TgQkdqiN8hnVL1L/ffACU0oImFQtOS/20vzZnl/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MOlS4AZmNAqsyhks9Uph4qjO4F9XHdLTRdEQ0v2U02IeHHvhCqKYSdrxdHq7oSD3c
	 k2eCoNzBME00NQqdCQ1MU0jwAKyADLEcxN0JqsCgRm+98RQvIvvP9wvgszeE9/IGdF
	 jeLYIhaz7eCM9cFbKrfUO7btbylfBRygn7XNZcmRr1cn47pwqJX0uVYmLcUlIyBhxj
	 qf6c5xBJyDIS8poyd+WT4r/0CF0qwQUQltHE8lkcmvM8eZnQ+htnxtQuHjEa9cCw0h
	 1iaI23sRVW6ojkERH/w2QM5Xq6jFXbrQi+Gh01ZCSsPC2rr52MriCHjTqS7aAF5KMG
	 OZgOMZ63/KopA==
Date: Fri, 11 Dec 2026 16:16:57 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: firmware: Add Seca SCM compatible
Message-ID: <abvsh5zal62capll2z2yy725byzvetgkhr5kxwrd6ys75ea3xw@mk5ikmaornww>
References: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>

On Tue, Nov 24, 2026 at 04:23:57PM +0530, Yadu M G wrote:
> Add qcom,scm-seca compatible string for the secure channel manager
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
