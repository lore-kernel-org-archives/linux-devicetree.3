Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844363;
	b=qAvATpQPbyq0drUT5J1uzDfRjGaAqF7cM7MpBxXHr/5rjvj5vl2JIq4CWKNeQu0vit1H
	 X1VeSMLDdAcunEL17gwu2nYT9N+zQzvdDKdn3ocUgdT7J2Sc6a5WAafm5yfhiu7wTUeiV
	 tP7udmnsufb1+HtllXD0Pe/n33AilQvpPyKHjU+q1SvFtd/bht7MmTI8B8zVUfrlWLWTl
	 W2dga+BwWCtpRrDYgsM02lqyfljuzWETUonyjyPfnYHA2/93zkbGSy0o9jzctq5DSCo2V
	 P4ZI/e2ej9RtYpipIuR+dol03YUpu/F0VgsiphpXs4gYIRO2RJAEtUOKAI5ExmvfN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844363;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=wiyUp7Ix+LHaGfaRpWn7G6Tc+/+IiUlmiZ+gQ7F1kDmSpC167E3Wg6MMetPIgq0Lzp8X
	 X8j7z0YaBGpFawtfXSyt3SlhGRdw0jDo9DTnDSF4u2+kcpC6vUKB3pmMBB6FqR0sqcn4C
	 uuCzZ4hvS7ES8InGXscih1dljo2v9pz83SO6k9GHhyrIGHYK4oa4q5vLLBsb/C7bW1dn5
	 5mOl9c0DW+NjFRan9rO4ztgXd87rNwvbJtRbneOhkZjfuJyI3kgZkRKTi6nrL8q4RXUBx
	 Zp/Wn+NXVL2Suys0yp5hiY5zFLx747kPmjhhrejrYXiBZqHjnjxDzimM/KFv5c42JJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0SnYvdm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CYr1cNIS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBBE606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0SnYvdm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CYr1cNIS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844362;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=a0SnYvdm35TfiMwgGLEqk7QRFLuOWd9Y1l9wMwd9o8/9lHsnBcMRP/QWBJFYnk2lrCl8Om
	shHTUHiZyNO7QBIvTkz53gj8UM6pAVNeZy0ngbu5MgAqhdxnC7pS36piVSQUroohYmcIkU
	w7GF52exWIs0iY27XCwS1jGYpbIW/0I=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-373--uabMYs_Ne-f9jtJ9G1rIA-1; Wed, 9 Dec 2026 19:25:59 +0000
X-MC-Unique: -uabMYs_Ne-f9jtJ9G1rIA-1
X-Mimecast-MFC-AGG-ID: -uabMYs_Ne-f9jtJ9G1rIA_1796844359
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a934be4c7so170897885a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844359; x=1797449159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=CYr1cNISX9ggCs6hkUMRI4zc22M7yTfzbJqKwOiCzcAKPu5VcnjG4S7foR7++p6y8/
         AkRCXw+Krup2ML6zNtjnNBEejpasGg5B8JnGQ0ZD+7sZMqpAG1sHUVeVa9xqROSW6giz
         kMutMudlNPbjfiCwioXzsqBw1jv9uXCWLu1A8gRI2nD+/d3dRBkgA7FBIumpmZEOZjar
         LSYv5rgPx6JSomkIl0HHiVpn9/z4xFiAmMfrI1owhc3YLL3bdTXVq/+5XRRZKbeRFPbB
         gi5c4zKKLmQ13KLu+fiYZck3V93Yi1HP72jVBTXxbXRbFwf0gtKGXFPKyAV/7hJHgasi
         x8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844359; x=1797449159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=fLKcJqZ+piMF6GBKMPK+y/jb/EwjV3x3xNVUlYFNIa7ljxxm4jsTg0czm8oC35aoQD
         ATFA0zi5IyKXBAQGsQgbP/aLDbdJAStgU3NDR/FYdonEIerOn6dK1Uijz88ALyZiqgm2
         1Rve8RFTJ4Lf90i6tCcs/fBzXGlBbt3AdLy5P3Mpms5RC6PH8NqJOc7WaGhHGEgo5MWs
         FJ1sblFZFowWiKN2NjL+4towRZT7RGVRk8ZgvAB4/dX55lddHpzssdVixAG+CQq/wmmL
         xTv9h4c06dHSnWkG/1NxHhhRwqknzSApGWAqr4q/WI7fIXEdEkp44WU+260ViE3Je20E
         EjsA==
X-Gm-Message-State: APuU4Z8qQNMBdl8QEJAxiUcZor0xfqUauM0JO5T5mjwbLK0HqLYaPMzZ
	wuyT0XZCTDVUWeD2jLxYIwb6m7oc2ohB4NDuTM+uiOkF0b5/cC7m1VSefWQ6UEGJnYbns+spZ6f
	ZVB+CKiqP4xCf3zfDe3mcQmpPYTwjNP7x4xwoQek9mkPEvuNh9FECUMDx8DPQlRI=
X-Gm-Gg: AZFdTZdeEcDYcvJNIC6LjAOBNUDcyJB2Lhz9Dmv5cRmWWV56Hx4xjaHGIbG3xH/yIEo
	OerK/OiTp+TlhynSYtnvhSwdJOvJUdUKuPNk7nlsgcCl8+kZ0YmqEx4wV1C1zqY6HbzfJ9nrNeF
	j4NKj7gFYr+uQyM7Gdv4HJvNY2zpm2Lk9OX93ZooBEnc+Cz+tXcGfbBQVwZGwytztEoNtAANSyc
	is12QSSBRO4otlXUDHrOI2aruCaXT968EmfhfEYKuuOnDxOS4yuPVPy8o39YM9+jkV5HbaVKJvr
	L3MvU7Rgf/PfFWVcT41ChMzwH+tqDp7d3zSYKMNEnBFReTIwAVLRYooBc4W6XnBE4VG2+Ifn2FM
	Wy7HpmNywLSF+mIEWpalDEEDbXCO3T0NfbksufDVPOYNzu2UZT6YcVuutBCjaaOM7r9K4h4I6gi
	kxA1myC+kToE6oqH03Eg==
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656442085a.19.1796844358759;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656437785a.19.1796844358300;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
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
Subject: [PATCH v2 0/2] riscv: dts: spacemit: Enable PCIe for K3 CoM260
Date: Wed,  9 Dec 2026 14:24:06 -0500
Message-ID: <20261209192408.2214327-1-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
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

Enable PCIe controllers for both k3-com260-ifx and k3-com260-tq.

This series requires the PCIe driver and dtsi nodes from the following:

https://lore.kernel.org/spacemit/20260727094726.890179-1-inochiama@gmail.com/
https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/

---

Changes in v2:
- Drop USB and rfkill patches, which merged in v7.4
- Add a patch for CoM260 TQ (K3 Shelf cluster server)
- Rename the 3.3V regulator to better match schematics
- Rebase onto current spacemit dt-for-next

v1: https://lore.kernel.org/spacemit/20260928231807.1757995-1-jberring@redhat.com/

---

Jennifer Berringer (2):
  riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
  riscv: dts: spacemit: k3-com260-tq: Enable PCIe

 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 3 files changed, 105 insertions(+)


base-commit: 88a521f887abdac4c7a1ec447f69b9da41647bf5
-- 
2.56.0

