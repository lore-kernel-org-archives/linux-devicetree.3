Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542192;
	b=a6G3SpuHcbxgZsfqxYHxvrjXqxdLHNXB5jhBUDW905yhkLw2MtHBibi4rc068q16gUD6
	 hi+Mo7RmooIzXSQfPig08mvLgUInC97U1Cv1nC4o1F0oWg7EI6iBCqX0wCc7QYXEt0HkS
	 yaqUzQ1/UIX/P8LhC2GpupG/HvuEB1jsh6+8nyUU58XYhWlwCbfrP9X0rDtZ66pQsL2ze
	 XTTxU7reZvyrAm3RK1lrAdHCvGnXi74LRBBB50UqqZNZZQG08Wo6o9NCmlTRb2tRanTeH
	 /Tw+ci9qmoo6qGKlhCRXFhjHLCzS3obset8wAuC9X07bucg+f9YodvAbCCfbVY2060w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542192;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=WLrMV+64xQQCfv8+0whp3KkrgJCYY4+3cpXAxaer5O8=;
	b=GVdng+WSeuxlJjgHrJMlZCPPsZpK/hZkZCOnaONl3B5vWw56e3J15hgnLHbU4f+B4cDV
	 Wa5181n8ruDEo2J7u/n6DUVrx00I0jDqYge7CoVUeaytkCh+ygnJIv+H1hvzb9mhKRCZZ
	 wzZT1F4HbfiQe64EJdqjucSgUQ8dK/fgmu4zmERJsKruO/F1xwNtoVDxYq9TvhzVwi0qz
	 m4r7xwmHm9IS6OOCVWK22QC/dXI9C//nWW0VFluCbi/xkA/LJ4Nuqw2te6w2t2hd43yk+
	 AuHpFCstOTeqy1lTmhQNDBcZeuH0zEj81mxLhMURlYG87X4n8QIgRU/bkcSQVsDwQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=3O59DtGg;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F5606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=3O59DtGg
DKIM2-Signature:  i=1; m=1; t=1798542189;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:m2iwXpkGcBcJb5bnLJWVSLY0k2V0
   gQIw4ELxd7kQnx+l8rymIA1hYnjUjerQpQ2anAN3X+U1/3hxKzmWvnT2OHkeyvMZ7sNd0uYXGQn
   JWR4vJMqLnBJd+EbPgXqdoUyfpP8ENLO8X6xVw2PDS32okBLzfarN7NO6fabMWaFoqwPkw7xCAP
   gTXBYmh3CUJlQ4mpbhjm8XLv4xYXG4vDLHwau1BO9kOGAIslYKiEwRzhf3uB1VCZLcT6wSvrkUK
   f+M+o+ysgKaYZcJr2DvDDk3EsTxAoRzmo5iVHh0obTAMJU7SQC801ElBev2FCqVEm5EI8PO0S44
   pFVeBgFkYIQf+g==;
Message-Instance:  m=1;
 h=sha256:
   IAupGfZhO8gdzIMIvu7v2VQ/xkjrg6olj/eWIRnOFuw=:
   HHnv9R0v7ioeePtjJzogMQDvq+rRT8P6QSMaturQ/y8=,
  sha512:
   tTOxm/jmDO1cgMgNEcdZSOn/Hxef467zBB3tBtLQSDXwDVOEUs5hyyKHSscegjW4x7ArN+Sny+Y6KERqoFACHg==:
   X7sl8VfN6QZFLg7iAXeRpMXR+6vf3HlryUhOUqWXt9A4lDecRsNTnRz7RSJ7SZC2msDeOMOH9CZSdJ1oAHCSnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542163; x=1799146963; i=jonas@jonasjelonek.de;
	bh=WLrMV+64xQQCfv8+0whp3KkrgJCYY4+3cpXAxaer5O8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=3O59DtGggejXk8EWqkHpS3tmGt7OdIaZLEOM6uIb72Xaw0ROLccAp0VDjp77sFum
	 OQAR8szFOOzjeGOh501dvxGVp2fE2MeRwNR8cckYpMDY6WU38bztDz+MKwRtatHjB
	 bqIC1cQsmpdCxLWjQV8DMwVbz8CQ5Y6XGAnx96WS+bvmwXCSBzUW00AwiDi0fFw5f
	 1CcrZP/rRwgzLj59dUXv0I+1gic84cp2s4j8jtEYo/9VJQKUSsA34zDfgROiU2dx0
	 A51KUqmFG4KdBiMcO/W3faIM7BqQGr9rks0sErqrBUW5WaZVQ2SlkDmdnZ3FJ14C3
	 kwcpSW0U7dOSZf/nOg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MoOMq-1y6aOR1TcO-00n89Z; Tue, 29
 Dec 2026 12:02:43 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Adilov <adilov@tutamail.com>,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v4 1/9] i2c: rtl9300: select required syscon support
Date: Tue, 29 Dec 2026 11:02:20 +0000
Message-ID: <20261229110228.3051048-2-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229110228.3051048-1-jonas@jonasjelonek.de>
References: <20261229110228.3051048-1-jonas@jonasjelonek.de>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:urqjodqfPRexvil7MmouKV6sZnVhTLtelF6dL+JeRspeoQ/1O41
 TZN5zw+A366iSZE+SEnlTgDNLm3sr7raW2gIzg2jHkA5AjB1sBOAbJN1VXQSZS5RsHanSLr
 mHo3WszzsFVdgtUisn3CPUfZQ+Z5GoS5IGblsTpnJTjj3hg5wGdyQ2nXyOdNdHuib1o7wRZ
 zxhgKgY9AuxfDs62EaJKQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:69nK13iZQ1E=;KRldlnpZZLHbn0T5szGkMAfnmOh
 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

The driver obtains its register map with syscon_node_to_regmap() and uses
regmap fields, but its Kconfig entry does not ensure that syscon or regmap
support is enabled.

With CONFIG_REGMAP disabled, the driver fails to compile because the
regmap-field types and APIs are unavailable. If another driver enables
regmap without CONFIG_MFD_SYSCON, the syscon stub instead returns
-ENOTSUPP during probe.

Select MFD_SYSCON to provide the required syscon implementation and pull i=
n
REGMAP_MMIO and REGMAP, rather than relying on unrelated drivers or manual
configuration to enable them.

Fixes: c366be720235 ("i2c: Add driver for the RTL9300 I2C controller")
Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 8e54f24bb06d..ecaabffb7b7e 100644
=2D-- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1127,6 +1127,7 @@ config I2C_RK3X
 config I2C_RTL9300
 	tristate "Realtek RTL9300 I2C controller"
 	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	select MFD_SYSCON
 	help
 	  Say Y here to include support for the I2C controller in Realtek
 	  RTL9300 SoCs.
=2D-=20
2.53.0

