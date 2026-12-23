Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018328;
	b=ftOn5kcUf4VTYUYOz3m5kBvBmTkSXo/e6KwYGOOBe5CnGvTKJB3pNP/Wm0anEEdmzvPN
	 UcjXTQOdup6tPcc56hvFftpRfHB4adkZhJRXRHJt6nh5umzPntvhKISUdEzXtUrTvQAu2
	 dhXa0KzwFSB8QJHtkyuCXmOhEtHV1CKbcTz8lOfuiIqpoeBjX3yYXef7Io3gq5PD0TSQj
	 YYSNKxB93b/OX5DlQSawkHWX4WHY5XKsyLlqWigWZpTezaqQ0AwpGMM9l+QZxHzU4ekys
	 hQkVap3xFqe6PSJOguDEIapIRcADOZS9wI4WZhGM4HBZJtnLLjhPc0w01W8AYWbFuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJf51Ur5RPkRazZ/eJ4DD1WHR4CRRzdX3O3zevLrFtE=;
	b=ELt2B/xNilgpYm5/qLx34CseD1gkHPCoKRhbh4cEJu1OxxYO16LKsmxBFl2wDSOsD+53
	 64QbZVkRb1keLIWLEegn22MqXAmfJTa0Mme5L540zsecDmYs2kCElLE8XZQKNcEaOy7aE
	 3W10Q6FsgtwlNCLLVNvyJRzgrRtaEAFwqItjlES82cl98sQufGUFeqyk3z4aERR05VMM5
	 lVmQWroyF663/1heQVt6IoOO1PVP39Grk1BZFVhlzqSDfDIJBmjNYWLwatWPCuN5DFt1i
	 yW4ApJo1NiqnnxP+xi/LWYokP9vBxY3jkx1BtUSSlsyi4k1Zai90sbeUyg8Fx8wGuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUDAK4UD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9A8606A31A;
	Wed, 23 Dec 2026 09:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUDAK4UD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4ABE1F000D9;
	Wed, 23 Dec 2026 09:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018328;
	bh=dJf51Ur5RPkRazZ/eJ4DD1WHR4CRRzdX3O3zevLrFtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LUDAK4UDyjfx4nyTgoSa3uFLr8JTdyv0UYkCdnuiveP8HwpLiOOtVJ8Sc24pWITEO
	 MTjrlEvSY0fyFKXv/wLsRXNhiHlLt0LVxSBYXe4rbWiFfF9mtIRdrYTezk9lyQRIgr
	 9GfX1t8IWs7pumc8coqY5AwE4UyfN+1ttEBnz7KOynSgJeA8eaztoUJkJZKVGqELAZ
	 +JYo+RXplaAPIhq2mqCxeM7c4wZwuM2bBeGxfC8RHvOLLzt3JLNQG/wD9mEA7DV4al
	 bdcwIiqe95GyS8bvXGFlBLmFwG/sfA37DWvOE7bjqxucGXAyBTqYy0qlNE+5auWvAY
	 3EDvdylUhV3sw==
Message-ID: <sashiko-outbox-285868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8550: extend the AOP merged region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
References: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:32:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sm8550 aop region 0x78000 mismatches sm8650
  0x75000
--

commit 9be3b9226437978a672ff386a5573c9bc7cbffb4
Author: Neil Armstrong <neil.armstrong@linaro.org>

arm64: dts: qcom: sm8550: extend the AOP merged region

This commit extends the aop-config-merged-region reserved memory node in
sm8550.dtsi from 0x74000 to 0x78000 bytes so that the protected memory
starting at 0x81cf4000 is not handed out to the kernel.

> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/q=
com/sm8550.dtsi
> index 03f6d40edea71..309fb161d8446 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
> @@ -876,7 +876,7 @@ aop_cmd_db_mem: aop-cmd-db-region@81c60000 {
> =20
>  		/* merged aop_config, tme_crash_dump, tme_log, uefi_log */
>  		aop_config_merged_mem: aop-config-merged-region@81c80000 {
> -			reg =3D <0 0x81c80000 0 0x74000>;
> +			reg =3D <0 0x81c80000 0 0x78000>;
>  			no-map;
>  		};

[Severity: Low]
Should aop_config_merged_mem be extended to 0x75000 instead of 0x78000?

The commit message says sm8650 covers this gap with the same size, but
sm8650.dtsi sets aop_tme_uefi_merged_mem at 0x81c80000 to 0x75000 to cover
the 4 KiB chipinfo region, and sibling QCS8550 device trees such as
qcs8550-ayaneo-pocket-ds.dts likewise reserve 4 KiB at 0x81cf4000.

On CONFIG_ARM64_16K_PAGES kernels, a 0x75000 no-map region ending at
0x81cf5000 already excludes the full 16 KiB page at 0x81cf4000..0x81cf7fff
because map_mem() rounds the next start up with PAGE_ALIGN() and
__free_memory_core() rounds start_pfn up with PFN_UP().

If only the 4 KiB chipinfo region is protected on SM8550, 0x75000 aligns
with sm8650.dtsi without withholding 12 KiB of RAM on 4 KiB page kernels.
If firmware actually protects all 16 KiB, the commit message should drop
the claims about matching sm8650 and needing 0x78000 for 16 KiB pages.

Also, the comment above aop_config_merged_mem still lists only the four
original regions that sum to 0x74000 without mentioning chipinfo or the
extended range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-topic-sm85=
50-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org?part=3D1
