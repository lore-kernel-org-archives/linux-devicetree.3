Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756919;
	b=Alc5XOW3B2rsJb1ZsW4cPBGJpknxHlDCOHeXPPMFHDgF5UdlH1bskTmrZzAsTxDm5W+b
	 pjD4hYfi35eKqdg1pEQsR0XUXmAf2gd8aOrgO2medx93p5t8iqWajNeZsKQmpTg9Ic/Qm
	 6Efk8Sl0W+iiaqZVraHQZXO25ILfxRdVUWFVxeFLsPSKIvolF3MXyBr1dd5rAYJGKN6WW
	 G/DAAbH3oqL+ip0Dk7uF9DIQXTQJixAeJIxaLL6sZVm+sHPrgCUFBmrOrXm8rjdm7bI2p
	 U8kCQpF00zMwZPiJGf1E+4X2Zna8wUMewB/H4fDCu8RYoyckBGnOsTqiOPjSBqy7JrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756919;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PTlivMxowdjnLbw+/wpKil5wnMGatzONiubA/b+TMpo=;
	b=ksgdSwlMcP7PpRMKvGUy2Hh7kmTXK8lwlF8JciOBl1fIyqqBwXhx6atp0poMV3d68vfx
	 udLbhRd/X324gPskLSFP+tnegRMiW0i/Q/BbZCSOS6zV4XlrcCic4y7HhOuPEnPg9BTdZ
	 adXG7xqWMhIc6Z3W4YfIqIS8HZceGuXhLscLiTuFJt3hEMzZn56AhNb/0EU2qBP21+dTG
	 4XR7bluk+Hb/ae5sxcFvBlJgpXngWS0tlxhxCubkFtIqZ2WhBd2OgfQgIjXjwUzYJdec9
	 XsejQRC06d+xb/sM6erV/ePkgQ5NmiPuYwnzScel3h4uB/fMIMHcyhnTItj3h2pq7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw;
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11251606A6A5
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11251606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HnLE7zkw
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756916; v=1; x=1797361716;
 b=HnLE7zkwjxE6BS3E14snJHIiKzVpfMjAPYEawZlNnSQav2hXxn+2DrwlkWCmJi+gOZWwfU0n
 boLU+PaT/tgBNMNqriU4RqiKkDSDIxTXyf1203xKIs3WjTCrlBr8I7rQHW22KvoZH/qz3Ad2dl7
 upgIA8sBYyPM3mO0r0TmZuU8=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62373a41448d70ff;
	Tue, 08 Dec 2026 19:08:36 +0000
X-Mizu-Trace-ID: 62373a41448d70ff
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:40 +0800
Subject: [PATCH 3/3] riscv: dts: canaan: Enable gpio for CanMV-K230 board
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
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-3-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=633;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=7F6m0wqSUfeATbCUzzPaNLbcKO/VCHY5Ia+ayb1IeHo=;
 b=IDK+8aFkvTWAIX+6ksjokv/sbM+k+SXPDfOW0qz7Fz1Mdlk/u1mz+YCN39XvWBy9VyRysuay+
 T8KXV46TzwLAIJek6WiWLrOseAH6uAujj50a6FCnW7U2rawHOkPEdzJ
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Enable both GPIO controllers on CanMV K230 board.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230-canmv.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot/dts/canaan/k230-canmv.dts
index 2ba555f6de13..8b9c30ca2846 100644
--- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
+++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
@@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
 	};
 };
 
+&gpio0 {
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.56.1

