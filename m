Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963431;
	b=0OSSxqresrfJQFG+M2vsk8VFIn4l7HCGlGx+kT5lZx//yBROxDylN/n6EBl1WQE7A0xc
	 l1xmdAA+2sD9t583zaDDHtvnPyCvt4EnCdK7jg+EgFhAs6nROVaoN4+iLvqVBTvx5sl01
	 WBa0QVTBoUhRcsniRdtp44P4fwZGOb7P1bBYroe5y9pzsa2O56CwH9xbSg4sNJYlfuJTl
	 wfdtnIR7Z+xQCJzANb9teyK7Uu9K84TMLxaFMgAPo82iFvRHLNZqKpKv+8uM4DFY2xT/n
	 aopMQXercqrQIRboIr+oObLLEY6N95cvzxjsRRk8Mnsr1BJaCruLzapv58dA+X5gllw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
	b=i6zDc0UnM3HbbsGIRB5nv1e0xZtLedD7OA378JlzcZZrDxZhDzmF4uJccjMvnvNy5URu
	 qtAWjYF2romG73tEu3LX4adjMG4wFWbQvDbkgwGhlN4RMLPYBkhxBUEKdwL+zCIhEhjRX
	 W3SuLsWM+Yk+71yQ4c4rSQxN3gii6TNcxd1u3zesjKXjoPzsr6xhsQUoErX6bAt++sRXw
	 R7no0MC8xN72J0E6KWI1DBWTSfTkDX3jXTIx+kuKR7AU9hH3Jdn9uyhOJ0KNaBLckK+l/
	 B2bG3MYlMZRyvQXni8QsyntLwsc7PaiNITUltqznNe41r4dT0QYV5hTroZFXi9BgJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwgGfoSG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75026606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75026606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwgGfoSG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so14048897eec.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963431; x=1796568231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=IwgGfoSGnggdZrQTpzsOSfIyRodCEMEz6NZsn2hqnDRdG+WeMniK3UuNWUWiXNQsxF
         cXuxzjbudX+WYz8Irn/imu0Lv0XmiFzkv+wfhlSieYlwUkTEOo1YXgEkFfm3tZnGloH0
         dpmwm9lGiPp6z4lf+/4/MCFb1muPF1gQhw0i6asnMkxF953OMFmJrIYX9mKKcguIxQGl
         FQba7RIYhCeg2eL1CjUI3xbp1T2FYYL2meo2ss2521DR1YTryKWv3L6h8VktO/fmw5zW
         b31T711oe+sMQnB/M3fl4ZizDyWIzWMVq+ybqA5j9qZaMfdhgbDtCZXkfC7/mYjLsVAC
         JN+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963431; x=1796568231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=M/zBfUANo/kVSZ2yDxMbdBeXu8h6qsFHgeLAcJ5CHRqYA6T35/YVjMal0xeeg+Soyg
         1Hl0bbwinW7CTryTrw6nhnEwQyMRmFEhfAaoQ2TU7+0rfV8h1WrBZNWbhaMhVCqyPe6a
         k23o+9wh/TI8FheYhwhUpufzwjcIF8DA6lub8uHZ8Yiyvcw+1JZpL2tDy1Sv0NMbUmQ1
         YqxTETJbQCgEg7J3hR6kaJVFIJotHfgl2OegV0qXco1l3aMYIrcBvo/z3sQBvrSJycH5
         oKAEkB90hxel0MQ7YATf2xIrK6iXYMMzwJgC/cif/9JA2OJlJ2dCrYoxTTxhaec6wdbG
         1H1w==
X-Forwarded-Encrypted: i=1; AL+hErFlw8KyVfSWGm0tbztSDwRXboWlA3wcWTq6VfliuzKX4jPRjxvxjaVizZntRl057egAJVOq/d95bAYG@vger.kernel.org
X-Gm-Message-State: APuU4Z9e0alP2APe6rEbAKBAZQqBWEZXOvPr4HBxhRcerRADHCnsVWT8
	XiAyzkI/I+zL8l1S+dOlzUBrh1H99KpWZi2n7EGUreXtmtxb/6rQmLmW
X-Gm-Gg: AZFdTZewRVAc4Y7QSj8EjqIwnlkHskK3eUEMCR0wLV7/SREmL2QNQY94YUvZtoufkp6
	ENtcGgiBUp9PKfBFNi9MLACBicxxe59PzBjie22Rhhw9qhsraH7OYTBNcV0dHGYow9w30Wd5x9F
	RIiVtCbfBJWphqeO/V85jVnadx+55bMsUI15aVdUTHmSqvsSX+t1apt16G5gSC6lhV8E6u0Lg3/
	glD25LhsWoiXmVR/liWJBxacDcC+1L9nNQMfoIL5nWio5GIJNlLQw8OPyHADbSou0SwgK/pplM9
	nazDbPgsG+hbpddtIK4XrkVdE8Q+U8DpSmwBwiUnJfVmsb9PA20IExoFPsBvwSDj+VnxXcr0uWj
	74hUdkRvu00GZtwZTuTbeyL3pLsxkCVR4vD4ZOcAWnwz3tehAlUVtuzSAlwxULfZKlftfOi2Udu
	TgzLxyawm1H0wVzbVQsZsa4MjN9vKmrYOo+Q7cRtCQESyLJDlq//ygJPN10X+fvDf8bB699DoHl
	l8OuWXphYf9ILDqxRGQRNN8cxA5/1+Hgq9plzsVvGbVqkX0lfWAfTnG1JVpKmBH3GlRiEbrykhY
	M3wiFRDJdYgkBNOX1G9UQ3rOmVlt28g=
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr31099912eec.24.1795963430559;
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature trim cells
Date: Sun, 29 Nov 2026 22:42:50 +0800
Message-ID: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Add the K3 eFuse controller and NVMEM cells for the temperature
calibration data in bank 0 and bank 7.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
Tested-by: Aurelien Jarno <aurelien@aurel32.net>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..af1a758788ff 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
 
 		/* sec_i2c3: 0xf0614000, not available from Linux */
 
+		efuse: efuse@f0702800 {
+			compatible = "spacemit,k3-efuse";
+			reg = <0x0 0xf0702800 0x0 0x400>;
+			clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+			resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				soc_rtemp_trim1: temperature-trim@1c {
+					reg = <0x1c 0x1>;
+					bits = <0 8>;
+				};
+
+				soc_rtemp_trim: temperature-trim@ea {
+					reg = <0xea 0x2>;
+					bits = <4 8>;
+				};
+			};
+		};
+
 		mimsic: interrupt-controller@f1000000 {
 			compatible = "spacemit,k3-imsics", "riscv,imsics";
 			reg = <0x0 0xf1000000 0x0 0x10000>;
-- 
2.43.0

