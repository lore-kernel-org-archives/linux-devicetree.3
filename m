Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440381;
	b=yh+hlB9U8YcGoU+UXCAOMW9RDBj7Fby3mD99WV3baueFoHysuBiHjVxlulFzgysFHhVt
	 +bl+iVPkd/z9A3F4nDhNc709lCc3yNtw8dlI3acDsmKuUthaupCZI7Ydn/iattz8i2XGH
	 vu/ROknhEWzfEJEGQiZqY5FJbyYzjIClv+NhHBc/X2w7dHBDJCaMIQLXW5SWwwINCW//M
	 FF7N63Zy8rdT1nnyQGj4YeyaxT6q+FIGBDPfjaTA/AhUED04e1g/QHmmjR/2vaKFF2CKA
	 eZperTqaU/VZPUS7fsUBX1xP8JgZKk1LUH8DChwooHCiZ1uf/OAWITbhV1BiZmwDdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440381;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vPcaZMYnI4gaeu87zWbdCt/AbqhMMpx+2PrZIrRdhcc=;
	b=Iroe+VqYm7TYVM2lmpbKXLHyjuyQuQltJU5hZpgLnlMUPP3JxWL96xNYAc7A4OPdnX0k
	 +v/qZWkGWnr5mITWUP1pWM7BIwRmvHk1Y69toH5bTZj6e5nMmUmr5WvjwWVxpovi80g+s
	 kUEuKnkS4eCIXhBRABQYiq5bgZ5pEWuHwomucRhCPV9FXaGKvnOeblIW5UIKXE1enueGA
	 TWKKSMuVvuXc4UXqkVnDhx+XH3YKB0G+TLfitXKM8TRl6vCkRjj8KRqcyyVPc/g3MWoqo
	 EV8eTkn3SaNMeto+x7i4nLUHwQZVZBGQd1c8ZiXeL/vxK2ykxoJYV8dIGzGgNVZ3Nww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=du6AW+Zc;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072B5606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072B5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=du6AW+Zc
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Gsr4IdcrfQ6BbyM3EIOgNu3a3GrmunlDMCo79QtsHwo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440378; v=1; x=1798045178;
 b=du6AW+ZcU9kPB+TvWOVc0NVw3nJB90RhxCvJdVvW2xNor5aDKzdFseeKblTbLXBC8rFAhdog
 J37hhHb244AkC5lEx9Fnb4BQ/ko0u8Uvuy+k94GFl0i3OjIxjL95k4Ur8QCgBGFjprV32GYNDfp
 w9I+6VkVWwhesRcogTi5pvN0=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f36fec898edc1610;
	Wed, 16 Dec 2026 16:59:38 +0000
X-Mizu-Trace-ID: f36fec898edc1610
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH v2 0/4] riscv: canaan: add GPIO support for the K230
Date: Thu, 17 Dec 2026 00:58:42 +0800
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAELDImsC/22OQRKCMAxFr8JkbRyIWMGV93BcQEklKqAtdFCGu
 1vRpcufef/nTeDYCjvYRxNY9uKka0OgVQS6Ltozo1QhA8WkEoozfHE9hDteaRNjmeL5Lh2qyqg
 sLTZGkYFQvVs2Mi6zx9M3u6G8sO4/Wz/C8mMI//ovBmXhGHXXNNLvI79bp2g1waddi+s7+1wcf
 bLAP538v45PMEaTqyzXW1WRocNN2mFcV+zhNM/zG5cYeYP2AAAA
X-Change-ID: 20261208-zehuang-k230-b4-gpio-6df684a3f62f
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=2476;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Gsr4IdcrfQ6BbyM3EIOgNu3a3GrmunlDMCo79QtsHwo=;
 b=Mbm5GLcIuMwDQjrh3vec2VshDZS9xkedtsCIhLiJGDbe7BhHkMWoynWni5AlrkB8ow2sBXQy0
 I+I+WdeBH7BBMndAsvG0ZHhpOyTe8l2MuaV/0QkkAZPm5ZVtzYmJ4CM
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 integrates two 32-line Synopsys DesignWare APB GPIO
controllers. Their 64 lines are multiplexed onto the IOMUX pads with
mux 0 selecting GPIO; each line has a dedicated PLIC interrupt.

This series describes the GPIO controllers in the device tree, reuses
the existing DesignWare GPIO driver through a K230-specific compatible,
and adds the pinctrl support needed to switch requested lines to GPIO
mode. Both controllers are enabled on the CanMV-K230 board.

The separate PMU GPIO lines are not covered by this series.

Tested on a CanMV-K230 board with libgpiod.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Changes in v2:
- Add the canaan,k230-gpio compatible to the DT binding and GPIO nodes
- Implement .function_is_gpio by checking that all pins in the function
  use mux 0, so GPIO-only DT states work with strict pinctrl
- Clear the cached pinctrl group name when a pin switches to GPIO
- Use the divided debounce clock instead of its parent gate in the DTS
- Link to v1: https://patch.msgid.link/20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev

To: Hoan Tran <hoan@os.amperecomputing.com>
To: Linus Walleij <linusw@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Serge Semin <fancer.lancer@gmail.com>
To: Conor Dooley <conor@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org

---
Ze Huang (4):
      dt-bindings: gpio: dw-apb: Add Canaan K230 compatible
      pinctrl: k230: Select GPIO mode when a line is requested
      riscv: dts: canaan: Add GPIO controllers for K230
      riscv: dts: canaan: Enable gpio for CanMV-K230 board

 .../devicetree/bindings/gpio/snps,dw-apb-gpio.yaml |   7 +-
 arch/riscv/boot/dts/canaan/k230-canmv.dts          |   8 ++
 arch/riscv/boot/dts/canaan/k230.dtsi               | 112 +++++++++++++++++++++
 drivers/pinctrl/pinctrl-k230.c                     |  44 ++++++++
 4 files changed, 170 insertions(+), 1 deletion(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-gpio-6df684a3f62f

Best regards,
--  
Ze Huang <huang.ze@linux.dev>

