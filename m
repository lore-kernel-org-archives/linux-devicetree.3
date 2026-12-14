Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253864;
	b=wXsqCZhkcR5nE98jFIAdUjGsSiUz4r+BrVT7zlUO67Vmt8FvgbJi3JhrEK1ms3kXVjKW
	 vWraRlUgolRANn9peDas0o96ajMCyEZ8Mc/oySvj/qonqzA/1fMyJVGxqhqLMP9YN4IlF
	 w+T/evdjUg++dykyoyRl5LpWw0D/dB5JZx8TdjT9XrXfmBrW+tuE4dGs5P2rUVji0uWPu
	 oXbNBRM/yPx6WO6ZI9B5ISKkdJ62DPrD9BPtxrIGv6a5AQcohAsQE0L04AOMlYnuMpg8X
	 /6CnxMyNL9K7IlswMerM8Snd4Q/TjEp7B+lIYPQQM/6kce2p/SGCbC54ECOFOGP19qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
	b=IdhdFx4xeI7i8Iefe780VHcKz1f3Bd+0LQob6E+osGsmLmowyiJvVuLTN03HQBmVuIB0
	 3GUsixJVIu0LXn7MjlnRmnR5CylCwxoVnMHufRTH7ACEdPqyAW1qxKmEfXYifP+KkduwJ
	 bJOJT+6BDLyfgqFoFOP/9Qfi+0nV86J6EvGb+FCszT3npNPJinR61NAat7PLgeTFMI4xX
	 abTZL6Alt47K4HkRcH4qoqlBxtbOfQ8l1gSfyTrkkvpNypBRmf6Zyh6ifx7WBe9/GRWQR
	 kLR/yhlAlNBqXnmLrr9gWln6W2Ql4WiyZEl70I1lMsWXhpg0BzvF+VwpyhmDnnCUE+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAVZzRvk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0990606A33B
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0990606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAVZzRvk
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso2175006e87.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797253862; cv=none;
        d=google.com; s=arc-20260327;
        b=OrxUuBFkwvulOHaBrha3GrOc9fpZDZJc0pxb73baJSqKZ7KcfUhj83ja4cLkvDjTdq
         E+HDI7pUmwXXcvvkKtryXemfvAOQMwxR4tpzngw2+dDV37oL70UGG7IObtqUXW0Q+Qlu
         5rXqce5tDNxRrpXfZ2i/UAkCSD0qEE5TkOy/nKQ/OmvIRrO/C5wca6BNp8UQXuuw5SeM
         xIdGXWj3UR2f7bttZrAtt11YCIv41iXAW/6fdP9IEBDlxJ3PC3UCAYdNi2YXaMEpftGo
         +TECGoGkJ0m6msHm3dzQBKr+z1nQJqoOQ4nsTPeX49W9yt+W93P3rGaUFplC2rmJuMPZ
         gc+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        fh=GYLTd5/cZJA84KvfMUId53EYAkWbon1pktyuHEYvy9c=;
        b=mZB20vcFLWYi/H13JHQMEHEVI2t3kUd3wa3eSIr681KfISWHHVDH/Q5KUUrUnGl8GN
         ZQKORdXymbZCOCai+OV7XRBxvNR1Z4WNz1lctd65CAE0vSyP3bZCxTFAa132qieOhNuw
         B0rN3NiXz7Hx0vOIu0H2Wcm30yRiINWmjY49RXUrsqZbsZpS8p5qx9B5cS+6Yl968CWx
         Mk/ERPzdAYJC05yypBoB3g/hyo9y8EtgD/sv6kaL2JUoQU4rnY0kcbd+QmEaKCP8+YN1
         5USJiXK/XkaMFy7X41kUQbs6mZXmb7acwNDiZbHUDN3qAmR7LX1FRrxCMmbEw1na0TKz
         7M8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253862; x=1797858662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=zAVZzRvkFEtMx+QGVBFGBApDkyeYbaTQwg+CaWwFm0RG91h17dlMinDDCYE935iFPH
         rUjcJH4322uvSqagE8JOWE1wWAQQpDl8wJf6EJtgCi60k8jOujTE2eXdSBzEbjcxoLFY
         imIHOKMprOw4/IyaoHSID9ZPa4/1J88JH/RNQ4m2DEhjeCQWaTY4HvK5MaTjXUZxwWEz
         GNcbOHCFcXPeHdC1M84oBAN13arewk3T0hJZoUpnC/nhHIUb9ovu69Ykc6ws2Wp5PICG
         ZT2NXGT9wo+EfXBZeGsE16UOrWpbMVqjS0W19FC6brNJIieza5+D2pZNrs6DHymmkHkh
         nuKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253862; x=1797858662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=HNorbiFuxsGyvV1msu4iqIjZpzXwrzO+AAewqsxcnX2BT0H5dzI+s0NPImcdQXB8sp
         JB5s8FRp6XTvO9uoo3BYprAQ571YKko8D/Lrv8F+sdnn7oPiwQNwZ99KdAE62MWzxndq
         9CAOwsw0YPDJLQ8wsHl0JnfVTCeY0wcIENEitm/CHxyfXRIY/P8O21laqU2Zd+z2ZmOr
         o0fWjZyPnbdo3Aq78Vny1zh+l31Y4H4OzdQpa+6lIQ5Jtq9c1NuMxbksPmXoelg+RpmR
         ccsOhXNjwqu+9G/K4l9MWDquzNm55dRwmfixz7Kj+DBDbeCMRfD5osfFFqPvabwI/A4X
         Cw1Q==
X-Forwarded-Encrypted: i=1; AL+hErFsOgEUmws6kp5X4UMxRor90sQRRT5RPuWe8L8Ze6DxY60N/mK85Mf/PzENUdTv2U3KtoBXjAfGLMVc@vger.kernel.org
X-Gm-Message-State: AB4q+uFcW+nD+AYhyfkwXTDsocrsHh6k+2JUJRrUZoLFTUp8O6FOBwy9
	ZHW9hAVMLLpQ+G9t/5psVFNcKu5+Y9v29hDPjHgfO1UwLf1/1bMrbSzGM5hyfHMnfriOrds2CCD
	Xmin6NPDsvW1ZlgUAifzGqNZeiE++bdU=
X-Gm-Gg: AZFdTZcJ0DCh43FlKgtSmD+P+y36KAFMqu4lJFHFsuc9ILwZOo59IadNAX8uUmDtxol
	yelwbBB+ULTe1UUFn+0jDa0v53E/PT44RwiVo6Qrhs1XCR9C6n+M7LtXkZuQZLPDF4dRtVrifWK
	4dt/Yxz75bNBlGRBVJHm7rlLR6aYjUlt+5qzQDFIq04ZdFvgEtn/dcgz14U56usvuF8ReveTitq
	jQGNbDgJbO4BPc2a9rl2oj0qQTZNqCN+ediLdKEZ02Qaw+Pp5olmWQ3RuwU414sZnJnuPDGxbPP
	sW9fwIm+rhbAOZlxwY0vbs3YIs6xpLn1+x2OFBcxkR6iCqwv4kJHH4aiyjEs/+GDhWww02A7+Lx
	kvOUji7QKB2Upo0ZlTk11uSL4qzAnuVCXzPBYsw9Y9pNvNTWnjx/lHfdlKGHWi+O/LdNkt+wXv5
	9dQ+nZIPMlQEgbWsoy8gC1Vqm63A==
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr1650657e87.4.1797253861539; Mon, 14 Dec 2026
 05:11:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211151831.898287-1-festevam@gmail.com> <20261212084842.1569261-1-peng.fan@oss.nxp.com>
In-Reply-To: <20261212084842.1569261-1-peng.fan@oss.nxp.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 14 Dec 2026 10:10:50 -0300
X-Gm-Features: Aa3M54qA2x0a4PkUjFjLr9u9cVgd_jRVSZkYSpoKZhxi4tSOKCmpGO6Buqq8Yyg
Message-ID: <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, stefano.r@variscite.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Peng,

On Sat, Dec 12, 2026 at 5:52=E2=80=AFAM Peng Fan (OSS) <peng.fan@oss.nxp.co=
m> wrote:

> Per the schematic [1] [2], this board is not using 25Mhz for phy XI/XO.
> unless I checked wrong schematic, otherwise this property and the
> rmii_ref_clk should be dropped. The XI is driven by SOC TX_CLK 125MHz.
>
> Stefano may help confirm.
>
> [1] https://variscite.com/wp-content/uploads/2019/07/Concerto-Board-Schem=
atics-VAR-SOM-6UL.pdf
> [2] https://variscite.com/wp-content/uploads/2017/12/VAR-6ULCustomboard-S=
chematics.pdf
>
> Same to enet2.

That's a valid point. RMII is driven by 50MHz, not 125 MHz, though.

Stefano, please confirm.

Thanks
