Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784167;
	b=DZ3hgfCPb/BnsxjsI3Yd5yb8hURQSqKNwlvRDr4wdCaYqhYoPVsvRBupjhlj5cZJn11l
	 1+0KkUqjmEfLj2XD8r9sCFvwVzvIdfyqluYcYo2ZXDZMR/A39PTmhXcKhGmJ4eDlBmIWm
	 mzi5Z5M4mefT4bHIrzGtjWOqFdLeru5tZFeLdAp/gF0JhCgsc9MdT3VDrSrpdjramds9F
	 1o4coX/UEYu8F9C8KME4qeoTNe/WCrLzWSkRKWQHoPMeNzDw1cYoy22XojDcTx06IZWkG
	 8XH2o33+JxOXxz0Rs76+w287c4ivBCZhFy5dIuizMG92GN/N+48Ds3ZtKRkh5jkpTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
	b=PbT6iBHbMv9M9WLRZOktRTWzmbA+FLALwfY9cCDUqjW3dafMPah3F9/MD2sC0YWpMNPS
	 YZiLK6P0l/qGQ5+Puaey/caxAoMtT9+2IRuaR9zFTcdOU1U3iYxXYTj1Dss2oQOQKLGpZ
	 fUa1iuHFud3Wj56na35VYj7GvlfWO/qYB4l5q2/91by/EDUrwhMHNbDedVPErI+KvkMJ4
	 XWTfZW4DKHz76WfLOPIK/d/XLacNG/dgitubPY32Qd6V0tJIxKKAf1kEfs0KZ6A2R3FmF
	 WpVOP2OEy+sX29VCR3pewbfxXvSNMm2n9UtOuq+ZmTrtWnPmu3y0DwztP4o/0vURJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oWm/UPM7";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B1E606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B1E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWm/UPM7
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so83308a12.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 18:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784167; x=1797388967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=oWm/UPM702ZnHBRkPPNrViXduGQPwNlpAVoceDRGQmQ5zbHDijFTUlT1EC/8qZWE8a
         tZiU9TfBsbBuL6bzis3P/nowEpigLrgA7xMlmKLPfUrqxBpaNm+HHenZoVnZV+Tbhi6w
         OWhsdMDnPlbf3aADHFyVgQrhkgq3i/ivk22nvfwJbpb4BNgz4Cfdf1N+XZi9vNLnwsav
         hkb64xPtKd6HLbO8ZEKE/XXk4U9LVGLwkB4Y1QPdR/7WEy6D4EHPIVn8tk8t9kP0AEjG
         pouXsHDhICxz9P6lDL/2yw70eJxSkNQ5IQJbh74skmmF+W12Eo0B4rERQQ8TtieYhseg
         dlEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784167; x=1797388967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=e+msNZg9jOCToHHP7lo4qDfvfiKWsub2tuNBGCPDh08M7LrO6ePFlIono+NQ1JD4Kz
         IcITu4ApK00rDlW4ipgzJ3xXuF2ZrwOdL2p0BsHqTTac5s5xTXeAuJF7JUbRU9x9F4UC
         nsKodBTQCJDw8u7GIhsOYOZznIecozGssX8CrmWadTc+6gyOH2hLrIYQuvFCTp0AZPhP
         6U7wAlMfzUanMaQkl+V2jLBTFtkumhb7O0NkIaCpzMPOb6kt6b096s/Pc4/Oh+5Kfn9K
         UfQoiI6/08180e4JcIPmETVe91r30tczpnDnV5p5syJMR9K0R0p2iIjLIpDQ5h2J0A7x
         KHzw==
X-Forwarded-Encrypted: i=1; AL+hErFmryMwuBKhQhVFff8eh+JQlqGECSwedswR3p6s46NNR8SvbNIUjsZJFmVctvMqxVazIsiwCPwiMQWG@vger.kernel.org
X-Gm-Message-State: AB4q+uG78qDlkS0wkkVXl3kdpy7J1lsDi3sa4Ny8ZYerM0EFPhNvavnz
	tgyyQfQMLXihdppdx5Cpqole2sX8KwFOM69LnQwyCuY8SWga772nrwr0
X-Gm-Gg: AZFdTZe8RiToZf5AEXxUOceP3EtUjjelwtEW0j+TGGEaeJchq3+I4FV6XCWW4xRLBpA
	H+JDVsIcUvt91T6LnCm6XBG7cgGsN9ifJawUPRJBGzbBq0SRHr0K+Ss42ZtxpcZuRPNk+Wi7HoQ
	5G7pdIC66O9hWsuLszMijjL6fjbAN95L0gwqP52kYjsI4T3vuwaeNzvrr/gP4QoQoQChVB1Fnwp
	nUZZSBw2Zm8t5Hv7mZYulVnO6vD1tpNO9HrKuucoTihWEgjsnyNaeeBDK78gf4bsTKIzeRNCVy8
	1DSTzUgKhdIcJXnqEeKeRiutmhb+MixJlYlR0KCxJhTdNqN6/CjnyC9E1NYiHtgDcWVQHO2H5gr
	yYaN6cjFAS+b7W6eTNeCkHKqpqCAjelJaHoBVhZ1fJXuJcJ3xXHeY131UwKrxFO9e4acVKth9yT
	aqDvY7lMqbZpXHNDq21T4fbBuk8QYXa0cl2Ou6OkLtGf9JBBHxLjZFgCymKaZFk/ClMDOzuK+9B
	NBMnpLrichXwsbjXNSCqL0UXa4+XzXRdJvdyO7PZh2MH5QarNWt023ELuxtUXjk03Sc77ied+zq
	u2BRyE7oMadVpWNkNjj4WFkfukJQWQFlN1MchYNe+KbJLCWBFlMensKOMUk=
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr1734550a91.57.1796784166767;
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm6772125a91.4.2026.12.08.18.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Wed,  9 Dec 2026 10:42:39 +0800
Message-ID: <20261209024239.38122-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179662867069.586375.1845603699771499087.b4-reply@b4>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <20261204005905.29740-8-idleassetsd@gmail.com> <179662867069.586375.1845603699771499087.b4-reply@b4>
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

Hi,

I previously wrote the DTS from bare-metal testing and the vendor SDK
and Gitee kernel tree, which carry this mistake. After getting access
to the E2000 programming manual (V0.8, Table 2-2) today and testing on
hardware, I found that 0x30840000-0x3087ffff is reserved and reads as
zero. Listing 0x30840000, 0x30850000, and 0x30860000 (GICC/GICH/GICV)
in the GIC node causes KVM to register vgic-v2@30860000 against a
reserved region.

In arch/arm64/boot/dts/phytium/pe2204.dtsi (gic: interrupt-controller@30800000):

-			reg = <0x0 0x30800000 0x0 0x20000>,
-			      <0x0 0x30880000 0x0 0x80000>,
-			      <0x0 0x30840000 0x0 0x10000>,
-			      <0x0 0x30850000 0x0 0x10000>,
-			      <0x0 0x30860000 0x0 0x10000>;
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;

I plan to send a v4 updating only patch 7/9 with this change. Before I
send it:
- Should I drop the Reviewed-by on patch 7/9?
- Would you prefer v4 to keep all 9 patches together, or split patch
  6/9 (perf) out separately?

Best regards,
Harry
