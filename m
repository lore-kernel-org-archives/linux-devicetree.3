Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934154;
	b=zN21PrQh0lBynwGxG0xq3SVa2exCUEVjYZWOqDuuTq0NwO5CvVLxyz/IsBndymw9aX+q
	 HMy+zxUhOMNAF6+PUHbaAca2lY/kXBSi2QgNh6FJYzI5RuRrbxL76/UHZUzJ0IyRSLBjK
	 StkOTzKvpgIcN57+NOZrA6IpzDZSxSxdepBs2ZlOb6kzEHt5KzXTfM+9sQEpeHj4Ycimf
	 I3pO1dT2b9+XSEli0duvl0h1ZHpim6h4JFbw28RywSMp0t+7RGmUmw53gN2FuG6rKh5h5
	 PcsjweAe8ApLGgFllXqRFN6bs08ocbvp1wN2EGmb2aQz3WaaeTdFHtNq3qMUfbKmZ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
	b=Z5J74zeXX9azIqpW7xUwcwnIlpzj7QfI8/xEi8fY8fLR4fW8rXxNTdEZTbwB8/25ASDb
	 smFeb/yzX8fwzPiH451yNsySFBzX2ep1mQ4INrWy4crtSmVNz8EQaEF1AASX136Q6Xgya
	 gjVKImTItTHBFNqO+L0qqg5Z2vXYjrmpKYYCTc97Rn1a873PmjSxfy9MDHmxCOdD/23Tn
	 VP0UpVxmOcFTmwchGo9jcPz677qX6L06xaDttDc3Xlp5o8cjXtOS0V1E18nWBve28e5iV
	 c3a0tAf9Re685DFm66SRFJgLzGWA++gaZp45Y1Jv9wZ949VMd52oXQGznOUQ+C8JbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS85hYUm;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6795A606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6795A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS85hYUm
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so443972b3a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934154; x=1798538954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=KS85hYUmV6AnucMGx2vWdXD0zNGuEL4UrH5Jsi0odFftlIoMszUojGTpui78gLCC71
         hSd6aDtYzyOIK8nPJZEL5P5LHx5u9IP/wPyvn2qeIzVzKx+0tO3W9xJzzSXZuCkXrGuv
         kiTedYXDASrvYx9yO/jssYpU0MDmXQDH+S/GWwfuvXgTprjAnFB9INHWWnOK5Zqw/Ltc
         s6JqFzE2dH0yWRmmQ0utOtw0mMPGWG/7i68CPSDTOtSYXcbDJxEp3licw+5vbCbMeulw
         3FfreQFVkxNI0fzlJPhHBDA6sasA3RfuVW1deLTV4VicEATYlY3eIsZaYS4KSpnyTLKY
         csgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934154; x=1798538954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=CGCdJLSgqSkoLHWdi2Hni91D/d2FAAGKpBZd+wkql+xNJeK31Qsm97suaYzh6zliiu
         Jb7/k18hDiNyQhiammt1gjCuGR8Kz+LAWhv0TgNQovYFOs8Mc79NNGYND8uTYUEQXurM
         Gnt3gql/wBJ/1Hq4VoHk0XPJjMgglczsXWjQsHOWg2MhoUgPMmwdylVD+Wl1aMMuHgJd
         EG8j+5/ZRT5DnxHnLpsmRH7bBJAr0VyJ77nUUMKMTyOgl01Tn+AkEP1sa0mWWwzwaHip
         t4IFTuE62+d2s8k5kBCL0EjfqN7HVgxHX8T2E8K/mmgXjXqRKOkhoDXZ/c5/TY9eboDK
         c73w==
X-Forwarded-Encrypted: i=1; AL+hErFZ3bzRBXmqFjFCuPLMQ4P076G2s0Atjt8eRmldPKQrQzPXeekIKJ0gtxQqFnSkH6RpUAdHo9aHrN6W@vger.kernel.org
X-Gm-Message-State: AB4q+uGYndg3NoXL7vnmyyLa20nPqy74kIYaVKTL3/oD8uhsWsVzzgYp
	PTzIE3iyXvhwe4qhK5iKzQj1vWhZVessm07EXWXoO2WIWZV5hhi1m1Ro
X-Gm-Gg: AZFdTZfBvxZpihw92uuR+wjD3lRNcTs5aZX1qXZntwYBlM1Mm2zkk7OLhKO8Ycub/se
	ocSFbbQZcd6UTB4JHKGDuJvsF8Kn5gMXUzfoAB0jCV8AW0wnMdUJP/VZ20zdUtLVmV39GuO1doC
	1ajv0nO0fUA13+DoU4BTxgSKnAyJJgO3TfEUVV7h2oiQOQlxTkPgeD/7FKfdMzDGkFpVRX7JvoC
	F7SPjO5VkbX/smGUJh8X/NjrPKfOyPsBn40umtnq+xbRjcLdasYBB4dA3eAzzxFaIEjFd09T+MG
	pqZ9yhbxywUxt2lSuu5LPdn14rUI23svqf9kx0CkpmBMJaPRjCXUXRsrbx0RIAJw6LZZhhQjIze
	UVDoKfTsVa+Zv+gcFOMuyFSp+82iisF+Um/CtVMieYdav4nEqzR2BXNiXOPHcUGvlWFjTtucrwy
	d+gc2SXFsMhZxZXrsteSX+E0N9Fw9miDzi8OYnt9EWVqg4c6CTxOrSi5E1sb3lb9tviZHez42vp
	idn/qe0o/NvKDRKtwkZ0x27d0mjNAZJLeL5Y71DmKbXXQ5RVmOkenrQc+5tTTqb3SibBvnf0oqz
	MSsn1k2nq4Cr66UuowRwQBmw8+cZX38xaC+5BOd3Q+XsXiUyn8BSaIm+OjD3PlXKDvqd4fvrneH
	qH2g=
X-Received: by 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr1607705b3a.32.1797934153320;
        Tue, 22 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm7951244b3a.31.2026.12.22.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:09:12 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Han Gao <rabenda.cn@gmail.com>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>,
	"Guodong Xu" <guodong.xu@oss.qualcomm.com>,
	"Yixun Lan" <dlan@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Paul Walmsley" <pjw@kernel.org>,
	"Palmer Dabbelt" <palmer@dabbelt.com>,
	"Albert Ou" <aou@eecs.berkeley.edu>,
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
	"Alexandre Ghiti" <alex@ghiti.fr>,
	"Anup Patel" <anup@brainfault.org>,
	"Inochi Amaoto" <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	"Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Tue, 22 Dec 2026 18:09:05 +0800
Message-ID: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222100347.4022361-1-rabenda.cn@gmail.com>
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

On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:

> Hi, Junhui
> 
> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> 
> > Hi Han,
> > 
> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> > >
> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> > >> the ACLINT SSWI or MSWI [1].
> > >> 
> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> > >> Today that is the IMSIC, and with the SSWI driver built in
> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> > >> 
> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> > >> 
> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> > >> the devices behind it get no interrupt.
> > >> 
> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> > >> ACLINT SSWI specification was never ratified [2].
> > >> 
> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> > >> MSWI enabled OpenSBI reports [4]:
> > >> 
> > >>   Platform IPI Device         : aia-imsic
> > >> 
> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> > >> device in both modes. The MTIMER node is not changed.
> > >
> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > > marking it as reserved?
> > 
> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> > may provide a separate FDT for the kernel rather than reuse the one passed
> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> 
> When this DT is passed to OpenSBI, what action should OpenSBI take?
> Should it simply ignore the "reserved" ?

My point is that OpenSBI should be the one to decide this, as whether it is
accessible to S-mode can only be determined by OpenSBI at runtime.

> 
> Thanks,
> Han
> 
> > 
> > Best regards,
> > Junhui Liu
> > 
> > >
> > >> 
> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> ---
> > >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> > >> 
> > >> The MSWI part is not tested on my boards: they run the vendor firmware,
> > >> which has its own device tree. It relies on Junhui's test [4].
> > >> 
> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> > >> ---
> > >> Changes in v2:
> > >> - Drop the RFC tag.
> > >> - Use status = "reserved" and add a comment (Yixun).
> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> > >> - Commit message: updated to state that the node order decides which
> > >>   device provides the IPIs. In v1 I mentioned an access fault with
> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> > >>   is gone since v4.0.7 (Junhui).
> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> > >> ---
> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> > >>  1 file changed, 4 insertions(+)
> > >> 
> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  
> > >>  		aclint_mtimer: timer@f1814000 {
> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> > >> +			/* Not used: the IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  	};
> > >>  };
> > >> 
> > >> ---
> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> > >> 
> > >> Best regards,
> > >> --  
> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> 
> > >> 
> > >> _______________________________________________
> > >> linux-riscv mailing list
> > >> linux-riscv@lists.infradead.org
> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> > >> 
> > >
> > > Sent using hkml (https://github.com/sjp38/hackermail)
> > 
> > 
> > _______________________________________________
> > linux-riscv mailing list
> > linux-riscv@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-riscv
> > 
> 
> Sent using hkml (https://github.com/sjp38/hackermail)
> 

Sent using hkml (https://github.com/sjp38/hackermail)
