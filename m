Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380456;
	b=izdGPqwJScg2mNwgcaStivUSP29lgwuC+E38gHDqyQOSfMqd1eJoJCSvcW7STy6GUof/
	 +0wny1hMmYtthHmR72GxMzIC9Ace2Y1xvPhp1eMb3bDRbknLpcNJHbV5+geP3bbW3YC+E
	 KcGDKuWZg2FduwawP3wVH+aSjaJOBzK9kF/kDFWgcA5hC8H8R1Cvj/qgBNGvrpPz3i/zi
	 sfuVQIioMaHzU1YF3Espm/GGBtlkQuD3U/aqxV6/AeRpgDmESvGKM0+9YvoGwSyGuNxIX
	 eVtGxFN8pfeNDVEkUuOjNYxzCA6TYrbHRpqRpNWAKQ0VwAyjg+kRe3uZIpxD+pKQQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
	b=sAtMaLeWzcUxGMNHgTSusOkGQNxO0t+eJJH45xuyDQW0z2/lglrm8kWP5IlwaaSRcwKo
	 72bbD7jbg9uc4C68Tl3QTmHWKhkn99QKN4nd7fd5r0UOErozRpF4dL+j0TSrl5+iTDl1b
	 +Wv61CZufqUX/LT2rkUHjFybiQeWSIiHp2tQ0GTCl+tpbjP2FVgygubsyglBYoq+lbYHQ
	 zOBw87u83V4JsDh5Ff1Y3oKC+Y4FRjRl50LtJwH+Gyv161z1/EdCwEHTu10Y29ge38ZmR
	 8+OIM0NHlVp1Q439IasL31KunJkuJ7rz7pt4HxILctzPlbVPdpPvnDnIyzMZo0R2EHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uty3kgOy;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44356606A680
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44356606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uty3kgOy
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so1401003eec.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380445; x=1796985245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=uty3kgOyc0EcoMQRNhrrWdQ/yd3yldC2ThOBuCsSvxZBWOgX6ddJaOXUnJa5AtBy3I
         q5Z364ZUftWaiF9t4NJQq6W68PPINoajvIOUs7/cwgAYv0L35F2dZWWZBIPnKzBiEWqS
         6p0vafji3Z6t+A4wBIxIAvrObn8HoaM3imjE6rBYgpQCVhxVLgAmovtL/EQYqDW53Ml/
         MSq4vr0MZmO1praT41rlHGvG7u02qYwFpcOSHCLu+Z1JeuPelxjr2NZZiMA2eanP3L0u
         LXcfoLqI4vC4PC1hV/MACxeeYOU03dylGUC6qcEBE1VhML3U4pwe5uFZcpIrGxyh3XEU
         BhbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380445; x=1796985245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=heZ0WFJhJfX5hGGTjm9Mr4zR8jiA/MQiL9d2KecYxClPbgw1nqec7RtZzMO08mRoPy
         PlTctkVRBME/k1MN+zHLOIuN1Uj1svuctHUS0sVTxRWV+PMiK2+tKsoYXTbtqijOW2eL
         qsq9y9t1hczm9lmyydju0ZieyjH18/KiKWm189fyOSwkhEEdq+ykyedd8iKIVRRj5XJv
         iKn4i4y7ikeI1oYQ9RcQGgJBS+y581sfaKCkb5cbKJEAT9Ovy29JChlX/3dEYX+zq5xq
         BcCdEVTXp0yoCOXuQp2aibIXf6RAXWx6qLU+0HgdjR6rzRopOzSRo3J2AtFitR8wGhfG
         RUEQ==
X-Forwarded-Encrypted: i=1; AL+hErEReQDylaXw8QLQ498bpMoAuA4YUknhBEmwnYQlPPN9q9KZFFmZg5fJZJRK/UMlDuRVZxc27DmXfMeD@vger.kernel.org
X-Gm-Message-State: APuU4Z+aKBP1MYSUdYu/Im++FKBtBBKHkhWyz9rvmitIfB5k0t8RwmRJ
	VIQqwHYNrrqNrv2/mmiFAvDyl3xrN5nZCuvcoP9NgRR9Mj2uOJ5DKVG5
X-Gm-Gg: AZFdTZes6NSTuG+UaW12QZmHyDWnzqz352L1UyCMvJ4UmiWYcRJ8fONMp9J0Fit6S1/
	0vtgbhKM1IF4vZYmz6ecuPWROQGKaKeI3lhaPobHYyI3mNAwhlPoqdGLglyaB8bBjSAndXycIe2
	k+R8dv7QBEcLhtfVWxsYjsrdTDpnLkKW2+oArxMOkpO1jnQbAYs3TN77dkXjVK41m8To2OpPJ4u
	/Y35OQlVGJII7UmNYPZkeO3G81g8Viynks3TqsoPAaODTCcM+uD9ZSboGRVojMLsVSqEPyLsQ05
	D58+5FIsZb5SJH93dIJCvZ/RC6Vec3C9mqJaoulsnTbaSPXH5dTqZR8FwkHDR+N7FtGONV9vAFG
	SkLKDBzg25zmk7jND0nc90dXIogbkEo75m+kpMu7BVoLQjecuklic3SDXCojW9fJuth35p4s19+
	zrCITC37Lnf0LLvBS+JQAVMGr4SRuPvCEjvTGqYASqOCsW29JTxNJhy+ko76VWhAizy27QBbheS
	hybCYzDpdmqWyCkTmwMIJC5K9H4FpDXWX2pNFDtkfhmVBsYClKKnc8wcth6EeBlkIJZwlKrOweq
	0QoL8IcUTDAtW4qX1NBdPcb7Bd6xlU/1lgENPG3McdhTbOWxIQBm4PbGFiZ34iIRvvnsRBCg1Bx
	Z6RZzOD1uEWXwDSmKDzwmX3P4KCqDT46JwXeQwsgw7YEMrjQ1
X-Received: by 2002:a05:7301:4717:b0:387:7d6:a91e with SMTP id 5a478bee46e88-387520d06e3mr1576082eec.6.1796380445317;
        Fri, 04 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm6995265eec.22.2026.12.04.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:34:04 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v7 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Fri,  4 Dec 2026 07:33:42 -0300
Message-ID: <20261204103348.59056-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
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

Hi Enzo,

On Thu, 3 Dec 2026 11:31:25 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> - Drop regulator-always-on from the fixed regulators and SWOUT2, add
>   the PF6 comment, use interrupts-extended and drop unused labels.

I booted the v7 A7Z DTB on my Cubie A7Z v1.11. The five patches applied
on sunxi/for-next e100b2aed274 and the DTB built with W=1 without
warnings.

The kernel was my lab one, v7.4-rc1 plus some of the A733
prerequisites and the EINT-mux fix, not the full dependency list from
the cover. The DTB also had a local 16 MiB BL31 reservation that isn't
in the patch.

- 8 CPUs up, AXP318W detected.
- PMU counting and overflow interrupts work on both core types: 200
  interrupts on A55 CPU0 and 276 on A76 CPU6.
- mmc0 at 50 MHz, 3.3 V, 4-bit. The partition sha256 matches my lab
  reference.
- SWOUT2 stays on through its consumers without always-on, and the
  unused rails get disabled in the regulator cleanup.
- The heartbeat LED blinks.

dtbs_check is clean with the bindings from AXP318W v9 3/5, IRQ-bank v4
2/3 and my UART v3 applied. I didn't repeat card hotplug or SD 1.8 V
switching on this version.

Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

Thanks,
Vinicius
