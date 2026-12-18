Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797554441;
	b=R93BqYr6nVxnkzOlZNDaaqI7Z43kTnTb39hLZB6WGa6f6r8w9LNnNHuYgj3vA7quIE5F
	 QnJsb9czCE8GPDP25a27d1Qf0HgoEbkzjZ+zu2QWScirwjUinUS4J4uXNhe/uYFiZj6pg
	 GH6Q+WSdHvK5nMXTlc8f7HkMhp2rCnn9VgzvOxhyaGNGx0ttwyX0lECeVKwcFo/85CQUn
	 8KWpVd1DihpNMmbhd8d/XoUVll3+hjQxCd4PhNzIYDDBbGd6OS5aN0GjbdmIWLkLdh0Yd
	 zZBmVd3yZrfUGlHNPQVPBUNZRQXtMlfIiMuApyEc6U74JGjyrxoGfoxBxzpJaAl8gDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
	b=b7vJ0U6K637KmuY8PKoPWjfcDxhRrBGcQMS7XbXsNRSyr5tl0MSqQ3UQGeQR5yxTrdBf
	 CNedmb8ggqEfk8EOmojCIJGR9Wcu/cme1/POEFSWvjztryYGZHK/3o0n+FKBhGVkpubp1
	 04zHiVvaMoV6Mu5Pf8PAUVBIW++r/YPd4sOtAFFBu5608xfqMH27gSvPc8+pBDXS7kNap
	 EJcgk1vo4ABlk7eneFsUyCx+438+1wt+UGoPD9iBjLhFVxIT68kD62VzbU/Ul3x4gFpCj
	 7nJ2hU29S4FdKjXAmDlqMg0umRE+2GRnzkSBotmex4sFID/NRtfBpKDHvHie6jkhavA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iLyautss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE536606A323
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE536606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iLyautss
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso608025a12.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554440; cv=none;
        d=google.com; s=arc-20260327;
        b=k8LHApaAAby1CyNPlSVwWceczwgUAoqnbM6TiQD52FZGJ9LiJswuoCyplqq+Kc5/06
         t2X0PgnMJ/iZmt5W/LGWbYOPgADT16TeTwPchflntE8j4ds8nyWuDhTa3LV4PMUc/i55
         xlTsexkpwbV9N0dxkr44SbIg4aGM0qKHzrRn//ZNyMZhbri1cOLbTFU1sTdMvqNIi62b
         2j2nbIhvENBRvkD2Z6K2SLCPhlzN3FjvbDPZ4W8UoxZMj4eMHK82ysfuhyc9GAdiAj7m
         k1fL73o3WKH1e+OAHxC9SlDuwTWzp819YhcLggrj1rS1uw0mowTZia3XSt7vSM9vCiwm
         nlng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        fh=zppfaek+XIpG84lepmBuO4hjzKFbWrSPBd8Ut8Nql8Y=;
        b=X1l0bxHlqga6U6OXqXJG4Xl1SEh0tBN/0rnh+Ma8lYH/kdxmao8BFS1O1gOulk7uHW
         ljAzt9q8w8rp0UN8i8dAnPx+RPGWkx7GxCOe25ssisVC9PCT2xKCx8KOJUsSGic7au1k
         zXAt6TzlochXLZX7OybPIq7JkbSDyO4EJoOM5SI0J9BBYOFhKi3j6AkHUvT5eNSWLCfL
         UIG31xNyZPEk6ApUxnuTGQMfVNYu2fFYbdpFVdm3Fx5bzl8V0ho6DBHSmK5W34G+/GIc
         tbOjSfQ+cGfT0tgURgqKhFaqBwDAKGVLyxZeYpwHQvYiHklY6oWI7npRsl8NssD+Tz83
         Q/OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797554440; x=1798159240; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=iLyautssvP2ly9owkw7VNWffar8tg5dIXM1P0T5OTLKeTD0YkwNm6BAGBwY0QHPaAH
         7fCl0Hliavh48ruW8bCu8GYxTkSHjLxGGW4OOADqYEReiqxUlM+2XVIxp2G0RxFTCkgz
         gx5mhKb11DCmZbEFkMt2nn3401H83UhzfbhiwJjt83kflXabiqBIPTr1gp6Osbq8zgeP
         Ezz8KW5CknNYIaNV3ORHudzQJCjJ6T7rAVbxX4p5QJY7BtomCx5DJgV7b5ObGfczUekC
         RhKiUFUHh9Cf87Rlo4ZNYzrYsRYq0f9D8xzz6jYstjmU3sv/EVkbmyRg/8L1w3hXh44W
         wRUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554440; x=1798159240;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=modkMmi4kIiHVukHNj2w3ycscLXEuVKzDQrer3qhMcYCxiLFjD/VWkpFAaCe9HloVa
         qMLxIDxIBH/VoaxZCZbJtoh4+4QqJZ8lqqII7kmI0kLtZ0oIlf02TmUU+hn6FqQ5TX8d
         E/317mLpMI/y9X7gPodE3JoZmGcrvFF+neznKKQ0xrhlIXe1BFA5c7cv6CdAVRfLxq1e
         i1G+R0cm0vOjUZAbrRnR439V5gy4thmOVqLa3uPrDzhnkdHe+7xXQG8sZgBHmjNS3hJ0
         3TBXYZ2IudSnmD2C9oPp2O2lV3NJXsAGCdKb0p6rKwhueV3FCWzgNOM6h9X/ZTCquhkR
         7yUA==
X-Forwarded-Encrypted: i=1; AL+hErEYxxcDfFHDstH2nr2JFhhuE8nw/SQYwzEv6YfL/NiERqwXyaOLVXcjoQgLCdsRGYYoXMwon8FYgOwy@vger.kernel.org
X-Gm-Message-State: AB4q+uFJndf2RFbMuNMmSkiEj61t8b46Jh5fAc2Nuu2l5P6Az0oGG2Wv
	4ZaN9F/N6UtnHM0FasPp40+dCMZns2DUn0u+0lM3hdcB7Lxoq3tSE8ZYQOGFyZp0+SAR6XHfxnt
	HA4b/gXJzWATAm+9yLTiwiWw2pmBOzcyKZuamUz86zw==
X-Gm-Gg: AZFdTZdRcfsWw/AcNOEKyEkx1ZMGpkM9nH7BuZNjrGR/K2FRAR8SofYAewt0xIfbEHD
	ewWCiKxXkmQqytQydVEV69rrTdLF23z90Je8F8Zk9K3e9rIxlpNLE0SNthmRgFCKDSwa4BTOlQH
	pPE0/GQyZ4zeO2eR5I9e4Kh3paaC6rn+baAhInIZV/F4wMwspDvuvrX4A/6kzWHrvG6uwcnAT/o
	VpUYS2dWUIsqtjpFnSFUSkUvcwo2FSxbybtBnK4LQ/xwuw37vuLRelmLL6tOhMSZwCfXK1D8m9F
	DqXTFmwbxUJhU8Hj/xn+7nHaKJ/VARzZOojJQuEiVCCkb0N+ZFD7UYnJYDJdtBRI7oC6fZSNS5l
	e7WbNw3YgNv5TJ4JeYofLV6UZ4W4QA5UZqIDS/LkCjzCJo8gaAR01Bh0MQv6p+3pmxkBWK4ccTR
	IKKA==
X-Received: by 2002:a17:90b:4fc4:b0:3b9:47df:639 with SMTP id
 98e67ed59e1d1-3b97013dd36mr2915084a91.11.1797554439803; Thu, 17 Dec 2026
 16:40:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
 <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com> <sashiko-outbox-276411@kernel.org>
In-Reply-To: <sashiko-outbox-276411@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 01:40:26 +0100
X-Gm-Features: Aa3M54oz9Yo8uJRnOc-nkGtDWV181SUz7P3eKDFwgq-rFRgd5zV_kQA_GK_DvO0
Message-ID: <CAFGrd9p8GNWs=-_5mZszRfm4QX_FrwQ9GAbQEDAPDOihAnOg=Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: sashiko-bot@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Thu, Dec 17 2026 at 23:49, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the posted writel_relaxed() to MTK_SMMU_WP_IRQ_DIS in
> mtk_smmu_wp_irq_unmask() drop an early SMMU interrupt?
>
> wp->base is Device-nGnRE on arm64, so writes are posted relative to
> smmu->base.  arm_smmu_setup_irqs() unmasks the wrapper IRQ and immediately
> enables SMMU interrupts via arm_smmu_write_reg_sync(); if an interrupt
> arrives before the posted unmask lands, IRQ_DIS drops it before latching.

Right. The unmask done by request_irq() is followed by the IRQ_CTRL
write to the SMMU, which can reach the SMMU first, and a source that
fires while it is masked is lost. v3 reads IRQ_DIS back after the
write in irq_mask() and irq_unmask(), as the driver already does for
IRQ_ACK.

> [Severity: Medium]
> Should this fallback path also mask BIT(src) in MTK_SMMU_WP_IRQ_DIS before
> acknowledging the unmapped source?

No change here. The probe masks every source, and the core unmasks only
the sources that are requested, so a source without a mapping stays
masked and is never latched. It can only fire if IRQ_DIS is back at its
reset value after a power-off of the wrapper, which is the next point.

> [Severity: High]
> Will wrapper state be lost across system suspend when the required
> MT8196_POWER_DOMAIN_MM_INFRA1 power domain powers off?

This is known and stated in the cover letter. On the board I test with,
the boot firmware holds a vote that keeps MM_INFRA1 on, and the wrapper
and SMMU registers are unchanged after s2idle. If the domain did go
off, the SMMU would lose its configuration too: arm-smmu-v3 has no
suspend support yet, so restoring the wrapper alone would not bring the
interrupts back. For the same reason, runtime PM in the wrapper would
not let the domain go off while the SMMU in it has none.

A resume_noirq callback that restores the wrapper registers belongs
with the arm-smmu-v3 sleep support [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Thanks,
Alexandre
