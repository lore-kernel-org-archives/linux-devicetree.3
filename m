Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660023;
	b=hIiEJODKhFAETMWHgOEduh42iABW1SpBFBUeTJIlxPEOEhH/yoDvCh72yH4T1sVpTCUj
	 P2ogygmNSioidHLKFwZHFVGr2H3e3qeWRFzD/VIr5CCt+JY1lAL5qAWXIXJk9QNzkhYvp
	 mNOqy0SftEBl+DYOD9sYngX47rGTqm3i0RPM7m85fgej/V6l4zknK4uy/hxJ2jeFpztu+
	 6KOx/z1qK119qyBGCmH0hoot8Hg2Mh+CcLxHGmJYVUHBe5pUqHRS566n8C6obkNC9m3SL
	 QFkzNBxT+CsM2+t5r4+Cj6yERuN/CdcR9zqvQrBWFmJnGcJkOpYUzqYgouhiGkKvqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660023;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K9Krkjf4R1H2dLZQ/EAjBxLix3yJF6Cv+J/OGCaiMq4=;
	b=JRdPwkvTlIqPww6qK2vViZurKQFUVS1FcL/EqWxzZJv5cqQNrk0hmuKti26NmhBRvUeG
	 k8gLr6p9xDEr/ac/AqXNeyUZUBW2/6B0idYRKdQR0jdhIQHbhdzsMEz0xEchTCU1SNlpK
	 8xdL18p93w85Id/P5Kegz51MVI1RQkNS9fIv3dpBeXzFfwC4Ki6NLaFQ4H8a65Bugr2iu
	 JJqj+mU7CkmREiE/AzgayTiruY8icb3/TgtQ9Il+kypSqovbK9T5AK29LVv3HEromvLAH
	 Ks0l4Q7/ent9yQqlmjOZPiu2ax2nXJFcB0rHzO1ryTZ0RA7KGWOJX6AZsAtEPDnadRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=S4QT0Qdw;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9564606A69C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9564606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=S4QT0Qdw
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 2028C1F8DA;
	Mon,  7 Dec 2026 17:13:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796660019;
	bh=K9Krkjf4R1H2dLZQ/EAjBxLix3yJF6Cv+J/OGCaiMq4=; h=From:To:Subject;
	b=S4QT0QdwWQ/kcaTZJXfaxaAYfHoYmTUSMyphr1HpgC/f76WzN89GYR0ZPetU/XDEh
	 xaR4DT5LKgOk2JHWsgFg7cFpWuZFnDmqIU+L2AAKo+Tm1q4j8E/FJbuGvG2bIxJS20
	 lMjXFviGlZHF6FoywMDzMpIyh+jgH43fCq03Lely0XsNRfWCmYtVFBQxtDQWepi7p6
	 /YvCtYpSTW3IYFYsXsgiWxEx9gBpfwfWj8PkAUhOg7MSBi5xPHRpXIIs4A4hkw8SQH
	 q+AUiDJqLqWLE/BudM6az+RdPoFLYEnO9DjA+dR8yiIe1kDy6NlJpyhJw1s5NRXQDO
	 Ny+cJp9rKTW6Q==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin comments
Date: Mon,  7 Dec 2026 17:13:34 +0100
Message-ID: <20261207161335.353425-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

The pinctrl_uart1 comments have SODIMM 25 and SODIMM 27 swapped.

UART_A RTS is on SODIMM 27, connected to ball D8 (SAI2_TXC, muxed as
UART1_DTE_CTS, which is the output in DTE mode). UART_A CTS is on SODIMM
25, connected to ball D9 (SAI2_TXFS, muxed as UART1_DTE_RTS). The gpio6
gpio-line-names already match this.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v2: dropped Fixes tag (Frank)
---
 arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
index bd66745312a0..ad192d6701aa 100644
--- a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
@@ -943,8 +943,8 @@ MX7D_PAD_GPIO1_IO11__PWM4_OUT		0x79 /* SODIMM 67 */
 
 	pinctrl_uart1: uart1grp {
 		fsl,pins = <
-			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 25 */
-			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 25 */
 			MX7D_PAD_UART1_RX_DATA__UART1_DTE_TX	0x79 /* SODIMM 35 */
 			MX7D_PAD_UART1_TX_DATA__UART1_DTE_RX	0x79 /* SODIMM 33 */
 		>;
-- 
2.47.3

