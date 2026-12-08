Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756777;
	b=0oFUMstQfsdlhxAlJ5Kdn1QW8gtd9ywWgwhYa352H1tScUla5wPY75AZ8VQozynMUXl2
	 nRhuOhjAKHODx9xqBtGqkClA5vPkF/B316l0NVqfd/WfLlL8ksqLvPzrg8Or8uawedOhn
	 sk695ZIo5LCE4QpvVwG8F1nMa7f52P6pbRUa20P0hH6OwiJN+O0c8nCXIWkT3w5M9+rfw
	 ELij+SWjf2e0qTu5feLA5WvqtuuwAF8PFyYk1Js9V+RK/amdKVdS4iKwsx63h45xkkU0D
	 GK5LL07T/y9npoFBwKGiWlzFIzd4wiLGpEKWQWVn0c07hiuWwQdOIcN26LQ0prn2pjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756777;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pW2TM4CpIYWDbRMdXZM7WbC4ts6j2fYNvFrbwrZdpR0=;
	b=QJyZzqk5qq91rRwDUzD7n1RePbNrhtA4gnNL2DIgbrNXNzhBSpfdLQ+FYRAhVLyUomzF
	 RjvAkzfDRsgCRP+5Ou+LrDfJPW1r+n5aplM7vFIbXw1PyTHLvIkm8AQcK/kc9h1pwiyC3
	 lbXR/Pmh2kW4xsHz9goXEhWBLrZDlkQIzoAr/EJtTXMas8IvTAVYDJyBrSgx6Y+iO5HZj
	 4AEaCTjZaESlTwO4dX4nU4SsaVzQs6BYCFfFFZEJ4MQtAova+AlGC9eYG+VJV+jZNgLHb
	 cXyAMDK7QPZr6XKPJb4+it+vfyAWFuak5lIazIlnZYFLmkSwC0NSOCVMCAhrWfDKr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w816lega;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA80C606A338
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA80C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w816lega
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756775; v=1; x=1797361575;
 b=w816legaajudvtAAZt8qUOri5H9MzTmrCF8naYUa27Fk6cQCMRmz8b3p0obQCVYINMMsb+Ya
 OudFWqXd25ePznBfzyF524wh9g/x2MeOrI6jfufsAAlr+wdlbHpVqpXql8bITglCRdPKdlqe8DO
 WpY9gh2dwDxWUXe3pEzZJ1rI=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1cd59ad480662273;
	Tue, 08 Dec 2026 19:06:14 +0000
X-Mizu-Trace-ID: 1cd59ad480662273
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH 0/4] pinctrl: k230: Keep the IOMUX APB clock enabled
Date: Wed, 09 Dec 2026 03:05:34 +0800
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAP5UGGsC/y2NSw6CQBAFr0J6bZthGEW5imEBbSst8nE+hEi4u
 6O4rJeXqgUcW2EHRbKA5UmcDH2EdJcANVV/Z5RrZNBKH1OtTvjmJsQdW50prA2O0pO3T5ShCzP
 Ss8WzStlok+UHYoie0fJN5l/jUm7sQv1g8l/x/2H5FWLcbzeoK8dIQ9eJL5Ip3xu0pKFc1w/ZO
 jZesQAAAA==
X-Change-ID: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1294;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 b=WooBmsQc65BliiB/yMyqaj/ayr+i3bOjWXc3A645Y6GTvl6eTU/chAeqp5a/P1L3l0YYOy7Md
 WvUylaVFmP/CawLBXL3FmOeyTRKXQAb8nhTP9WMYt1W4jz5n4bJ+tgv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 pin controller needs the IOMUX APB clock for register access.
Without a driver keeping it enabled, unused-clock cleanup can gate the
clock and leave the IOMUX registers inaccessible.

Describe the clock in the Devicetree binding and connect it to the
IOMUX APB gate in k230.dtsi. Enable the clock at probe when present,
while allowing older DTBs to omit it. Build both the K230 clock and
pinctrl drivers into the default RISC-V configuration.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Ze Huang (4):
      dt-bindings: pinctrl: canaan,k230: Describe the APB clock
      pinctrl: k230: Enable the IOMUX APB clock
      riscv: dts: canaan: Supply the K230 IOMUX APB clock
      riscv: defconfig: Enable K230 clock and pinctrl drivers

 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 7 +++++++
 arch/riscv/boot/dts/canaan/k230.dtsi                              | 1 +
 arch/riscv/configs/defconfig                                      | 2 ++
 drivers/pinctrl/pinctrl-k230.c                                    | 8 ++++++++
 4 files changed, 18 insertions(+)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce

Best regards,
--  
Ze Huang <huang.ze@linux.dev>

