Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223892;
	b=WGQE4LP5VI/UUoE69ca2Vwr69oGrqB+2qfIxMDvIwN2RXYbKOhsZnRk9iq+fKhUgDX2T
	 spj1Rm656skIyamvbQAo3IUDzwhnrGkbS92oYb3Jor84vkvpbS1YEViEPHjTtDDN81o9z
	 mv3ftto7REsNnDqTg2pE8Xe/ggoITzIZAQlhNvdMf0HJUDLmoshgBRFezRdl1jKjqDdAQ
	 rcvVEAoeMUK1xQqPuBXvaILdtcQ9HrdXkCDVcuKcD+t2SpTvGCyDwTiRg3MTbBcUlmgfY
	 U2rSFMwPBoA9XWoPK5CoABepP/V6is6PpMirJYPSJLefm9IbgrACiyYtUZEEFVlVbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2XXdYkgmCMv0BLswX3KGqyNWXiRWGCGpASkohfRuICk=;
	b=tAwhKJoKhdj0ADZP5RjwpN1TbJAmVk7A0Z+pz6qxNd3cpX1nr0/08+CGiWFjFOG7S/Tc
	 3vgpRQKssBdAxTlz7DRt1wk6RlUBY5YSd5JMSq7FS8VjBqV+U8Ydmoc/KmU3pAvTS9NUR
	 XzVWaDAM1LTvo7d1YKhlUP34+hQZG5IotHPX3L2Nbh3Y1HKp9ifb7aoZSHJWPu1SjiErt
	 FjJD2qGTRNaTUmF6q4Sy05Agen8R0EM0tFHtHrb9vI9gwg16fxLMoDSTIVEG+HrurXf+6
	 Vvx9KvcDrBia8Csbph2Aoeh3NtbNO8ChQz9KyCcqhvutP2ojbVPuNPPdK9n9JdnoR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MadSHW3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D154606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MadSHW3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57011F00936;
	Mon, 14 Dec 2026 04:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223892;
	bh=2XXdYkgmCMv0BLswX3KGqyNWXiRWGCGpASkohfRuICk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MadSHW3vWXGbnt+L7hRQRJOTqWix2quTL+Y/uM+5SAI5YQH+N5qtt7H7GLDt9TnAd
	 nztJCHLPcbAZSgscXq2G7oMG6M8Y+3gExu6ZMDJWZcyWtNFp8I2kwoxkkorS+oCMCm
	 OJZZdOOxz5Dhw2NO0oZh7sEzqXV+CfU+FV8/+8vzZdMpZROGuB3RHegOm7fl0zdh9t
	 Ve44tKLT8ufPWkaSntKSAfF8uYtGbSYfdYb3gWUGWU2w4OPCcaIszXaRanGInyQsCy
	 erf+rME1oj4/RQAnKsaiXvGmwpUvtTRxX4fualWs8W+6h1+P/se8qnu4ca7q928iBw
	 FIf9f1YkMuOAw==
Date: Sun, 13 Dec 2026 20:51:30 -0800
From: Drew Fustini <fustini@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Yao Zi <me@ziyao.cc>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH fixes] riscv: dts: thead: meles: run the eMMC at HS400
Message-ID: <ax910tvIl6Axkgit@thelio>
References: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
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
In-Reply-To: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>

On Mon, Dec 07, 2026 at 12:34:47AM +0800, Han Gao wrote:
> The eMMC node limits the clock to 52 MHz. The module runs HS200 at
> 49.5 MHz. Reads reach 43.3 MB/s.
> 
> Run the module at HS400 with a 198 MHz clock. On a 16 GiB Meles with an
> A3A562 module, reads reach 163.7 MB/s. Two 256 MiB reads return the same
> data as before.
> 
> Fixes: 8360e1bcc246 ("riscv: dts: thead: add Milk-V Meles")
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  arch/riscv/boot/dts/thead/th1520-milkv-meles.dts | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> index 1c9de6b37a3e..f23a22c5d08c 100644
> --- a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> +++ b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> @@ -100,9 +100,8 @@ &dpu {
>  
>  &emmc {
>  	bus-width = <8>;
> -	max-frequency = <52000000>;
> -	cap-mmc-highspeed;
> -	mmc-ddr-1_8v;
> +	max-frequency = <198000000>;
> +	mmc-hs400-1_8v;
>  	non-removable;
>  	no-sdio;
>  	no-sd;

Reviewed-by: Drew Fustini <fustini@kernel.org>

Thanks for fixing this. It is late in the cycle, so I will queue this
once 7.5-rc1 is out.

Drew
