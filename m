Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440481;
	b=ODHs9XVEgVckx0/hluWYvJetAVnGW7Fjpa6oFErBJXsx94VbcSJ/WgTak57FlHL90fGc
	 IotvMV4CFomy8mV9ed2qGocOupj+02FdFH7VGYYmvlV/xt5G2v2JDO5YeQMLc4QqDeKkW
	 jg7GQozhhWRfeiTMyH8LoN3NN8OKpBA3aboesRyANwNiAydL07BADANjlzcm/NX6bmUG7
	 tt7FdVIn994dcSh9qhe0eekge5wFSfbZ6Otjsw8UPNejCsFBPkiEZHZMO9c/JsL0L8YqQ
	 NT1ii4er5Ojz8SQVn7btdyxnMLzkFB8pfr4hNx26tbInsU9hygWwdBYt6QWWEGe38gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7y+0VeXCthiV0F8OTm0fn0ayNeRaoUGItAH8MP+3PYU=;
	b=trynvS9HeGGa3JeVgapSK0olc9M6N6OABCMVAWQuu3kowmuPG5oVCzslmnujMFngXoOk
	 LCJkd4+vYLbgGUKnMIHMQUrOPzHwEFrZkwggDnmBD6pa6/h7CuyLZIJcG02CYLj5IDRrU
	 uc8roazDQyuZd7O5O11nPxpInYWWef22MCoqrB58+dblr/4N6lEN8ppha7OB52ei03TAv
	 s7bayfhBPgFlTnuKueTKsHO1rYRDOqQMeqhO5JDOUkpQoqwVoYvhV9ly8noTSHF8/rb8a
	 YXfIJ0RJBUqFxBqgG/0FRDZnmMhXTjkqJGeW5GcxAnt8d8eAQMe9mLYK1qgP0qEcF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKRb+DbC;
	arc=none smtp.remote-ip=95.215.58.130
Received: from mta1.migadu.com (out-130.mta1.migadu.com [95.215.58.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0CE606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKRb+DbC
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440478; v=1; x=1798045278;
 b=TKRb+DbC5KSfTO8/peYCTNvHE5dUkX2hTMFube1A115c/BuIlW+el2idtJHBk5OejHsOW5Xt
 QbR8N7Ue82ZZpfNkzUcF2AOv/xldu78dKqbROtygf5Qx9b0d9W8QmiN9N2sNaQMqCwTI4e/0b8f
 2Q30jx4qEkgbvYKMdozA7Wuc=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5cc5199f6b050a98;
	Wed, 16 Dec 2026 17:01:18 +0000
X-Mizu-Trace-ID: 5cc5199f6b050a98
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:50 +0800
Subject: [PATCH v2 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-3-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=909;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 b=05oY3dRL3dedo/qOI7r39ghFc05psDukyC0iT9Y1Q23HFYxpx04rxMlUVJF9htQ3FjSzcPFE+
 Wn81h5tVbkPBB+ShvydvJuuky4MSTiLEIBE+yXnG7m9tICJ0NzGJ7pv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 clock provider exposes the IOMUX APB gate, but the pinctrl
node does not reference it. Connect the clock so the pinctrl driver
can keep the registers accessible after unused-clock cleanup.

Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..1eb1e3936051 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -98,6 +98,7 @@ rst: reset-controller@91101000 {
 		pinctrl: pinctrl@91105000 {
 			compatible = "canaan,k230-pinctrl";
 			reg = <0x0 0x91105000 0x0 0x100>;
+			clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 		};
 
 		sysclk: clock-controller@91102000 {

-- 
2.56.1

