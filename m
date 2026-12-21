Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865722;
	b=LeCzXSldLAEnZiVUX/BvtZUubr4Ku6DQAvQc8CXVZ4/gI473ycQjTZSnELuxFw9KZjFO
	 f5/1AsJR2N2Hn0NRqeoBHaV66YrztTNrWYZa/FStLd2iOY6r5ibgp1eGEjOt8cjYnFQSa
	 Mj5ymLAvXiFXsex5iGR4vr/obsAKDEhiQ/qyArhPhV8R+8ojVbPL1HD5ExavFm+874xRn
	 wyrlLC14WXhaQYXWdIVgKb+asbs8q8qB19srlvGEq/6sfEbrXLo4q3sWWRwUcUpxfDcss
	 fesbz2d7RkTwRlSltToaII7sWiqTyF2DifmbcK73NEvfoArOPlQpMLvfr2C5d2nKWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
	b=ViGV2nzjIg4OQB/RITvZ2DJzBEEHPh6Ev9ORF76r4AOE61Ga1FmM+eROrK3FvB5pA0Az
	 4+jed60TjeTycgfnQrLk2oYDpzK6dbjReFNl72xLXQHi+DMFTaKNnHEekPobEgGYQcp0W
	 X9J855O1R+/aVyFzjypydsuW6MNznW/s+6Hi4IN2CDoAnutpKv8cmiBtAWdn8tkLwejT+
	 29Vt6mCRSqLhRu8vTfMFhgNmRaBfH1sT9E0YvgwWwx712Z6WTzuGClqwx+K4YOWSMK5nz
	 4q2s1JLDrUMIUrFlMzQbgAfgEJgMjZWJpf8OHUsR8eO0QKRUHOgYjjDgNJoRKuP6t3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c99GX2Q1;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A46D606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A46D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c99GX2Q1
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2509290a12.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865721; x=1798470521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=c99GX2Q1Ni14mpVSwcg42/i2Ky18RVP5i+dlHB7qSppaCyzig71sB1MGTL+my772Xa
         WTT+T2NZtBMl3Qb8FKvsaYYaxgSkT6nxgazhwn+G84QioX0u3eZrEsKAnrR/XBzcNyPu
         w5oeBiUKYotWl8tklTrx3ydUL3DkvG8L7smUpWtl9oYr8JX1hofviEkbuTcfHJfu0NHZ
         /rSgADer66DnxG0N2Wsjg/l/79oHO2cw9h4a5fCw+ktQ8oAx/KpUdSzFMNBxfJUFJJv/
         rlldmC7H5XNLCi7b9AKqv/DoKi8W3XWhIMNXcX9cbUukfFnfe0xhlXEY2I3OPGzAvm3L
         p2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865721; x=1798470521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=Hd8r5pCzzNkNaiTJnBQ/Y0Fre7t5Ws3aJF9uI07HFke9hfxVGuiXMp7te7wDQPvLKg
         Kj+4/kCCBP4+8Pp8ohyYTMnc34v41RlJJRUJi/qiqtqrDobpToUutYtm7BAYO2hm/p1W
         PAwUlPow3MLYAliWh/WVWprLYoCJ+4pHV/lyV6zIslFOxsnIsi/EXg57nIScbMj/4JgQ
         tRJHn2Q2Bv3qKp62BA2GBJNejIEej8uPSLZEXxnPUJ13mZ9eGsT0ufHvrcYS0cwC/hX/
         1pPmXzuOcucPDvrTEGGrWVLh7CTimuw+aATAJGp3Xk5vmBrSHOn77PI5x0UgYDCFSuNS
         ON1g==
X-Forwarded-Encrypted: i=1; AL+hErEvmKp4tn1OyejtxmWXqbj05++aMGQpoy3ERRG+gqs7IqTvTdxZ9I+cmfymsfACG5bcsmXYpx9ASbn0@vger.kernel.org
X-Gm-Message-State: AB4q+uGgjAuI9EIt3Sf1ohn5p49TaQd422P6W2b89jNaqATn0998GUWu
	XhO2kEu8JAbY2gFdAXu7SmvYRglmo2LWo0XeVfhcbUm3lHc/Tg05pni7xZYRqX7xw4e8xeDF
X-Gm-Gg: AZFdTZfIiHjKU/nngBgmHjskkCCcTng4pIkO9pNlTYfoGgZ8uYtUPf6j4rmOWd8Q/ic
	SExagZ6IkMF+NPLeEY474DzOT749vR0J4ptUCo2aa4b94I3lFNgZJPqtghH9TWWbdT8PxUmZq8l
	j2z0lu7+krJWc0yR6E0BylCeLwXX4NeDKXKHzl1miLwdBY545C28fXyJmh7VBN3fDVG+h24o8yo
	RUSgFb9cZ1rodg5oYayy/fbBpbmTZ+iKONifzooDwg96w3MWgIXmzdYRaugWZ+WH3+HCG/X0jvd
	x1Pef/On6ABf5kkL/JHfov46iSiiPgB3fKr2j4j1/6CcmPXoqORMiJx1FLuNcFV7K7VH4PuN+2E
	zfi2rRbjWYw1UHfalIngnQ3k+qgQU1uBdqxZBzhvQIUy2RtbQtjR11H76nBl9LT94vvQ1v7CCH+
	ZtnYPcZWlBOnB6JALyFIXlRu3kz6ngMHUXPox4p1x6IgeITaU6ZKLp6JKdkNMdcjL/a3DQz3Edj
	Q11Xy9XiByJK7PRffdD4vZLNr2jiROsZ26yDHfvuQpATcA2U5pelEjmv5itInXoOAsVPf9jRAeI
	+TZwS5BMwYP98dHiHAZaUY3TfAtVi+6UHCbmX6zclxJINT6sVChNBn83c3iVWoS6Lw6GotSAZpE
	n0kQ=
X-Received: by 2002:a17:90b:390b:b0:3bb:75cb:c5e7 with SMTP id 98e67ed59e1d1-3bb75cbc6aamr3102537a91.44.1797865720936;
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm8504691a91.2.2026.12.21.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Yixun Lan <dlan@kernel.org>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Mon, 21 Dec 2026 23:08:33 +0800
Message-ID: <20261221150835.1678794-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
References: 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:

> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
> 
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> 
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> 
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
> 
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
> 
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
> 
>   Platform IPI Device         : aia-imsic
> 
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.

Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
marking it as reserved?

> 
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---
> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> 
> The MSWI part is not tested on my boards: they run the vendor firmware,
> which has its own device tree. It relies on Junhui's test [4].
> 
> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> ---
> Changes in v2:
> - Drop the RFC tag.
> - Use status = "reserved" and add a comment (Yixun).
> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> - Commit message: updated to state that the node order decides which
>   device provides the IPIs. In v1 I mentioned an access fault with
>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>   is gone since v4.0.7 (Junhui).
> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8cc..93e10c15a6cba 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> +			/* Not used: the M-mode IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  
>  		aclint_mtimer: timer@f1814000 {
> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> +			/* Not used: the IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  	};
>  };
> 
> ---
> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> 
> Best regards,
> --  
> Guodong Xu <guodong.xu@oss.qualcomm.com>
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
