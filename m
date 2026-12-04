Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358103;
	b=sP0W1K+1BhGfU2RQpoD0dTSB+x+boHPheSHYVxmgIPWZwVGFD8gxZudLEjmGRHyyz4/J
	 9vMPbN+WjKz4Up+Bkv6bvBeWSptPCUs0VgrAShYpO0zk145wOeWNpXxyHtHn6kEqGiSn5
	 rxnoWUTCbL0Cz6qZhkwDqFnrAftoiTSn19xbra3f/RF9DqDvWClzeTfaeZXuNyjCnxUHX
	 2Q3lExqTdtRSs8ALplaP6oV9lwNowvT7dLS2hwd9tn06hptjNLl7tNAMayeMh05O3ZmRo
	 +Exdw+kauBtn5yC1XOggrnpTutXEDQHKJMDEUOCbXi+jeEIpCoRXUUlTmEvcUVBhUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358103;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Subject:X-Original-From:X-Mailer:
	 X-Lms-Return-Path:Content-Type:From:Message-Id:Mime-Version:
	 References:Content-Transfer-Encoding:In-Reply-To:Received:Date;
	bh=cKWwXc1sHnaEbx+n8Tn4iY6L/+lFbI523z20bvEOPno=;
	b=LKbgSVPlC2hqQwEbHeBLoExkJR5IKEJwby3uT0QjiNzDqJoN8T+XZCofHPUP664PAkAf
	 uQHXXP3Xsa7/Y7JDeP6NpOyXkKo4V8RpZ1h8FhFs3lt7+GAH1LA0O5aGf5xHVTmzgoFyX
	 D3xhGi5QHPV/6mrLjrSBbOA2Fhhkuxg2PVziUXCzaR+sZS1j4dj+fUfEs5EojmiD7MFMN
	 RdUV+NeFqxhYpFtu+g9hjurldwZR4M9Q89lRUyfFSEeQuSSqyjF3z/MAUbEwMwJeiFADa
	 WK7cVnz8j09OXg0hCf0KaieqIh8IT4caundb0JYaVw5UNpf1f8rWBJxrq9bPXDRP/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=MnEVkJgZ;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18314606A68D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18314606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=MnEVkJgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358099;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=cKWwXc1sHnaEbx+n8Tn4iY6L/+lFbI523z20bvEOPno=;
 b=MnEVkJgZetZrQHZa9LqpfGvBJQ8r7eTm77dQSUM9zVu8ANbOd88c/klx3tZMrx7Rl8N0Ba
 ZLxMwoZDz5lvv4MEF+1CH3eAVVpEGoUEmAvB7MZE5x22i/+dwv5wT8LPO4EO7+xN98INLK
 bYx53O+tBbeREMEwAuN376Z+tmqyhXxcCGCeyEUedTXy0Tf/i8bdDt8aX2JWSI7k3aG6ZZ
 mYQXo9JnU3MFXttMQSepxPKYj9qwWKXdqY0GpidZkqct23dBcySD3nKP0Ibzn2zqbNzMa1
 BVpQg7QCAJOvczAyqOROINhRbMLdqhrViR5sN9NE7qzrTQwe45b/mSZ6iEIbnQ==
To: <linux-kernel@vger.kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
Subject: [PATCH v2 10/13] riscv: dts: spacemit: Add K3 eSPI pin group
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
X-Lms-Return-Path: <lba+26b123fd1+315469+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
From: "Wang Yang" <yang.wang@deepcomputing.io>
Message-Id: <20261204042112.2985112-11-yang.wang@deepcomputing.io>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:36 +0800
Date: Fri,  4 Dec 2026 12:21:08 +0800

Use normal pull-up explicitly and describe 25 mA drive as DS10 at 1.8 V.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33af..90f2de7a5c07 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -11,6 +11,30 @@
 #define K3_GPIO(x)	(x / 32) (x % 32)
 
 &pinctrl {
+	espi0_2_cfg: espi0-2-cfg {
+		espi0-0-pins {
+			pinmux = <K3_PADCONF(91, 4)>,	/* espi0 d0 */
+				 <K3_PADCONF(92, 4)>,	/* espi0 d1 */
+				 <K3_PADCONF(93, 4)>,	/* espi0 d2 */
+				 <K3_PADCONF(94, 4)>,	/* espi0 d3 */
+				 <K3_PADCONF(95, 4)>,	/* espi0 cs */
+				 <K3_PADCONF(97, 4)>,	/* espi0 reset */
+				 <K3_PADCONF(98, 4)>;	/* espi0 alert */
+
+			bias-pull-up = <0>;		/* normal pull-up */
+			drive-strength = <25>;		/* DS10 at 1.8V */
+			power-source = <1800>;
+		};
+
+		espi0-1-pins {
+			pinmux = <K3_PADCONF(96, 4)>;	/* espi0 clk */
+
+			bias-pull-down;			/* normal pull-down */
+			drive-strength = <25>;		/* DS10 at 1.8V */
+			power-source = <1800>;
+		};
+	};
+
 	gmac0_rgmii_0_cfg: gmac0-rgmii-0-cfg {
 		gmac0-rgmii-0-pins {
 			pinmux = <K3_PADCONF(0, 1)>,	/* gmac0_rxdv */
-- 
2.43.0
