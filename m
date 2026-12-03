Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269028;
	b=3k/65XYr9cF5QCJC+yGadejtirWYUtwuITz3oWhLsMXkUbA8Slhz5twapPt7MctULUCy
	 eW3PeBmg8PoFMd9sddLA+9su0VdUj+Cr5bLLqA4JyJYniVhoP1fbhwJzX5aPG6R4wZv/b
	 YSiOgkyOzjeGZUWZ5rTFhh0w0iaWG7vcJHa2br9blHus0kSkzHZXiKMZ3S2+cltMVXrQa
	 hFAWzQf1Nt24QtU3UxgWnolCpI4roAjZ3aBz/2gfLUmqOn/RG6ep1Ypkm76pCKIogv8c9
	 qQ72c0Y+wgI0K8n6UV8dkckdx1xsFNUF93HED1M0gNxhj4pU5Q+GLq8Ny83dUM29WCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
	b=dgdQJaJcI349xJF25Vx4692mvE0zfzC+LfWMDdH/NvZYQL7QgPDptv40/637HaX6DOwU
	 C7RD2WR8mH87PlXcz0rPvbI5JVhe0Vqj9pT4wmFF5n7vAWyGXeS1UQuSWYert2ofEq5GG
	 5UmcvzJNiy3wgKwTESk00jRcOYQdUqhEsgnpqu5/qf97gt2vGPNXmazQlzta0tQntnKpA
	 e7oS+lUzO/j5FkdsQcv+r++7yE04Yz76CM9sa9sYoQzdaAAX/l5TmWT3pDrv/i6UVzDeD
	 D2O+o8w8SjZ20XN/8Kt4ohbKYQIMuEJmqrhoYHaNTS1+1MklRfv6t892czHFSuJWTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEqB+r8w;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D9C606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEqB+r8w
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so3335649b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269027; x=1796873827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=hEqB+r8wSw8lRdnUdUrwl6qcurcVDK5BijwzVLU9ABbhWl8oniOb+MNBF/A4+dZT+I
         OJpNRe2te9viAXeALPE/38jweyDHNHJkOWtmSjYAEd1MTAEqhR2wKvzh0jYLczfLmTEx
         Ifr9l8rTsZggS9Gzc7wPv/e15EmMo9Z8fpT69/njt/KhJbWQN0qZAGT88JR3EPWgTbgu
         PJ63uA2sPbszqvlP1vh2fz9irMFw5ya/NspQROTbJ5ss7z1UDEaDicg4iDasLZNzkfZu
         WYcPXfoolt/IYmDb1u+ce6YOBVBYjVdsC/yvca237QfJWRzbEfLqDc/w5xTRoPIBXysW
         Q4WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269027; x=1796873827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=dZxYjWhQrzkrRCkmkhZrPc/lt3GcsukgCEygyL2Qhtbr8RVe/Dc0ivBH5r6NvDQefW
         rDmc7K+3ONUA4xDdZ/0FnuTkDPPVY+NlbTzQ+7nbvpqZw4qYaW5cNBKGqFtefisJn2aX
         1OJ9VQPflu6zFjVprDtBNKMMgW8ID5g/skN5rynKcAnsUCTMmcm6sQCehiXsF6Du65rf
         14uMRVZBs3S1Jge4owELGUHvLfdTA9wWRLlNhxwZuDf4+jT5kXbtLnez6Tf/EgHUzldY
         LXCtn0hqhLHfiU1SR93hGVy7WGR5n/c3YwKqYSieeY16D8lcN8KBwYd++Y/9ZKyi5cbu
         srdQ==
X-Forwarded-Encrypted: i=1; AL+hErHB1MG4hz+tBQa2OkBGb7w9yWSpcROyn9+2Tx5s7ik9Eg0uB2jGDlXyqu86ZSXsHrFgAcln6DMi7fxj@vger.kernel.org
X-Gm-Message-State: APuU4Z/OTAJOHeVoBABzHK1GqMRAU3bpmMPpl/XCJiAK7iekzY3eEZ7N
	rg3zognOzF8l4hwhGxmfE1Ep8GOposYeblKFgQYj0cCNeLCK2CuriIBC
X-Gm-Gg: AZFdTZeqf/WHDCAie5C6M2iMhEjL+bCUEiaqqEHZS8FL1IPvG5h12cO/OCzS1XTHqbS
	cDSOJ4NqEOJ49XmAYSHfxpJtzU8F5KsBRjD29GwuyZm0ytBeAvDRd6VSHpmOfw4lGCni5lW8Jxp
	q9avQ/M7I9FqsLlCegWBhP3GVE0nqLxLTXHos0HRo7R+DPMRuyaIzUTwpD5yH3t40sbeUqBO3kQ
	squE2XqeDgC1CQ6wJBnK3uBWNTLaZiwQ9imCti1qU7PdTvcYl3AV0jCh8DmT9Gfhght7Nb1tA0M
	nj0F/cmoYr/y4OZ4Eay9tsIZjfQwrUa27BAwVtW+BUmoLoqA3u4DpnUugn8D92fqkED2bKgWsnZ
	79S85qv1w6Ne1oMykjXRe93DHVo+P+Lh0FYLHPoHTHIGtcUd0jXyFfGEaPdCY/J2JAIbcOiEXoF
	Gl+C50OgpH5kkOWIRuxnEPfe+U3bHl3R2eXok7jXrdwl1ZU7IAc09ndrINx9giTCb8MB1C7Q0jx
	fynurDzU2bQ6GcJqaLh5wizhtZ2PbZwtJ5ttGwdHWCd+4XgGaB+WSa3TD7W1KYHFslcDnigf1U9
	xBsRkRL7ibn/ImJdx4KAPuYpzo3L1I3/22tmOWgPXkU2
X-Received: by 2002:a05:6a21:8197:b0:402:9f7a:141 with SMTP id adf61e73a8af0-4029f7a01cfmr32546816637.11.1796269027068;
        Wed, 02 Dec 2026 19:37:07 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:06 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 3/4] riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:21 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-3-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=rqIFrMNf363DAZF2Ki1ZrUw5spZPnoUzD4XafrsjTfc=; b=ywaR5V2qykd6vozPz4CPo8pnapcQapou3zpt430pn+19CSNBamfIYojRUzEqp7pSblBjEcPr5 lMTShO0VGM/Dyy4Bpmvaisih+TAnl487JEVHze8qlegXmd9suU5TEri
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The OrangePi R2S carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
index eb77aae9d600..a89970b363ce 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
@@ -158,7 +158,7 @@ &i2c2 {
 	eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
-		pagesize = <16>;
+		pagesize = <8>;
 		size = <256>;
 		read-only;
 		vcc-supply = <&buck3_1v8>;

-- 
2.56.0

