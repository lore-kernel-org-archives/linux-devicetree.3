Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844371;
	b=fpHGL6jms3ZtVNCFIpTpXtTxDtrgi5Rc9vjg8BybthP77lYWXMKXHaqJaXUf0b3FSY5D
	 j+o1fnAhGV9zip5GGYVPiRSbOckYeau63PbPfS+U3zpIDDH+p2Ij8wiWgDe0dz06u04XJ
	 EMTeaSbZdvZWl5TLeeingD6SthoyhYxtqTAaPPycGVAfzVVBIT/WQCC2ZfqcdWz5LfAzo
	 SPYlk7sOnI+WsVrir34Aqg8uyazCMnbiI0O/AOtsNByhJGNMVK9h2WSIP5Cg/kSw/6Uhb
	 G+ao3Ve/fS7G652kIWykr5VR2SRq0EgFC6ph5C8hwDCK3f2alLwKWH89G6p9itYp8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=TEDhq87LW7NE9Jc6k05Y06KmirIZlN9M0O+etnC8du/T1QB2+i/SgpRp793l478+Bs63
	 IbdCGh7jPQZkoqwgsQtpIOqK0JIv2/UdBDJZI35KaTu5vgFEsz6KgFfVDJlPzHGr6YW0W
	 b7r32D6Yp0iimggcp5AXpSDJn837hE4Gnn6gZFEgpgP+muRGuiXQUdSn76LA4oACPndhR
	 GDQrfj3ggPtKhMHH/b0X7YP1En5woIBuejWdni1+J1VteDuZnfOiUWOSGBFG9teAi5neE
	 GSenpKbiH2FCswrpbujlgFLSe6IooEp8PsfhZKDfRNRXRTFiwpt9GLhpcvgv737eUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLqukuku;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZbSwmXHO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F234E606A688
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F234E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLqukuku;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZbSwmXHO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
	b=hLqukukuWVpYTmQY/SJAJnyiMV+CLwDComQaPETILL8UHFVDgZ+ev5NJxz6/GaXfWR2Wrv
	oHCjyYCo1Re3rUL+5yV5+6gYumR7n6+j4k1+9Q60tWQYHix0YG7EHZLkhnUz+8wHeFD0XQ
	9GkXpCsABqlCSHn7QWgcURpuO+SPmcY=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-rPO0Lr98NO-szLDNWoCCHg-1; Wed, 9 Dec 2026 19:26:08 +0000
X-MC-Unique: rPO0Lr98NO-szLDNWoCCHg-1
X-Mimecast-MFC-AGG-ID: rPO0Lr98NO-szLDNWoCCHg_1796844368
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f2fafeaso196472285a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844368; x=1797449168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=ZbSwmXHOIivwya1g018XkLBB2RHPI1nB+FMmpY7XbfKmhckgQTNsyxnCbo+t1HpvM5
         i0jQ0MWc4Jh0jZjYJVH1xcr2zQt5qqhP/FJH3bBS9q5E9MdygkYl5Plbdo8HdPFDCMXq
         QUnHvQit7zoax585/4eWpahBKWVthoa4ni/xlgSVJTNFOBaCTx5P7rvVKvm5mnJiShK6
         z5pw49GBKzZxn53C4T0fDxTGcR9DBKlZDB6mgBDP3AfYGPkbV2TRZ3/3kjK914z7SCz2
         h2rF+8hj9gXDbV7CN5UuI8Q919HsqPg+EWENqCMwXQwWKLNH5LaAkwzQu37Ds/kGDypt
         0R3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844368; x=1797449168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHpuEYhmnKWZ0ueBm6q9XgRlHxXD3V2U7AviUqK31YE=;
        b=Orzm69IhfeAuAvW/ytLZZng7bCnGbe51nBXNnv5LYRdf/Iz50R4KnT4Ryz/YEvq7va
         osZyR31c0vVbHrnf6tPYnniDC2nLbJsUlkufc88bP6UsgQCh8f9rMToR/R+bAGxJa08D
         4qC8VBtRB/r4EoejOOwQ0drGDKAW6/+e/sPpoUwZ3EUziAMXV+liL4RaYYmBngdIZxGN
         AlO63PcbJcEBtlBq5gOOSmlDGUtr7p2V33ajD02M7cAvWDbMTIWtruYaQMbtqJ8f1lRf
         z++raLpbu3dhAyUtE2Sbb0szJGyQXdQWozzdPrJvssxvsdNzsXrgmuFLhvKITFHXvH+H
         lIhw==
X-Gm-Message-State: APuU4Z9WleHmLJfm0r/pTkffBDI/a1YGATqsmpRebJ6y4sj9ZtjfZduR
	0PpvF7wpc7Xfdy99MQebixedY9nUolSzYp4UjQ7hesk2/cIDp5PfKfSDes+aukw0E0CtjGQH4LE
	hc/x+KQaBrjXGDp5lIWYvf3xssk4ly5Xwd6AIWNlShiIQ6bo29c5TdgrGJXDFP2E=
X-Gm-Gg: AZFdTZcGHrAH7A1v4Zs6+wSuCp2n0LLjuZZ9RrhdIlmp1UBtKVXqNvopzbn83D5Xtj+
	VLZ9YZdLlWaPmY4k2edpPcy/cEKYr52Qkjb8cYEuxAJa5x6hpKevyYFjDxW2E63eS6sh+0v9pHj
	v35i70oV9e3azsS7CYQKf+wAqPRJfYklfoyK3GQqgqvbNGHIj+Wc4nPSCz6NMCUO029ABKTgHuB
	bx3TpGHaZqGGdzGSVE/dc6HBZByjorCgpjPobqSLc4TrnMRMiqB7xGQIMQJvlhObkrISeCVY4Z8
	9ud/qiCjwNNLvsyJ0VG5GZEBLx32piRdhNd2dLGf9PwQ9FY57tcKwZ9Y8/VLGDoavt227JKG1LL
	BliJQeZa8Nm4++MgQNcxdyQ6aO16yTqiLLzh/NUMqFHZJ0abPoROb1bvFxV6FEDh1jXbovmeAaZ
	dvCUAML31ITY4fmXjObA==
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675198185a.27.1796844367889;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:949:73f3:840 with SMTP id af79cd13be357-94ac2f589fbmr675192285a.27.1796844367262;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 2/2] riscv: dts: spacemit: k3-com260-tq: Enable PCIe
Date: Wed,  9 Dec 2026 14:24:08 -0500
Message-ID: <20261209192408.2214327-3-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192408.2214327-1-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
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

Each module of the SpacemiT K3 Shelf cluster server has one M.2 M-Key
slot offering PCIe 3.0 x4. Enable it.

This system does not use the K3 combo phy for USB or any other PCIe
devices.

Signed-off-by: Jennifer Berringer <jberring@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
index 758347f30b3c5..e2c4fedee9b7c 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
@@ -17,6 +17,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_pci_3v3: regulator-pci0-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "PCI_VDD3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&gpio K3_GPIO(73) GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+};
+
+&combophy {
+	spacemit,apmu = <&syscon_apmu 0x10>;
+	status = "okay";
+};
+
+&pcie0_rc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie0_1_cfg>;
+	num-lanes = <4>;
+	status = "okay";
+
+	pcie@0 {
+		vpcie3v3-supply = <&reg_pci_3v3>;
+		phys = <&combophy 0 PHY_TYPE_PCIE>,
+		       <&combophy 1 PHY_TYPE_PCIE>;
+	};
 };
 
 &phy1 {
-- 
2.56.0

