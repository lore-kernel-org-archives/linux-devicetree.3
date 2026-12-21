Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829769;
	b=AvzyW7Rq3hgDfhgVdUzYVhPWxqJuohRieLG/8k11upbbXswCaZ0PxmW3122bqEI9YkNG
	 IvJLSYwVm/M8u9vfZ4OSWSz77sLb6DTz1aWvKmrb77vtWe53OLCI+2v0Jsz0BOkq89g5T
	 kcYaxvRR/4JUBU+dKDasQFRkEaE06iQz93raxej6QPoyYe0C8jK4aT/pb+7V7ccvHN3WH
	 3vCTiC5U/NFaHtzKJzS6vUwXr/eFLgdlFLkxZjzpDWDBzmiG1ooC3Do3DVyDSEteGuXQP
	 kpIwY0dgQgViYA4gMA1/MBq2Hit3rGHQNbM3olsp4DYoThLryPpnDI718Y6zw9txPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829769;
	h=DMARC-Filter:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GOdjAjsOpzE4dPVwQil3Ieng3bcjpIFSLAkHxCJbVAc=;
	b=ukJSPYXxoLJ4X5EGIRe9vudcAemVCwnawyWp05DyEh28JtKnAzXCcA/8leieGkueIGR3
	 DdYUJDKwNajEDBR6fQtz6uaqCAKhMIkwR0s3On4kS07cXuyx2Yd5JcrHar5GlDXwFb/UL
	 4Tw3k9MIVOsRMX+bdM25M+xZ7YuhdW6SfKAWK5YhL5vjIKpTjRsc+G6TqSh5YmHTQYMV6
	 yYlUil5t6HkKi0cXUV4NqOiOYdp1KYp3CXg5I+MVk27WvxzZ6YHgYGieVfZ2uXeHX3LiG
	 XGvazaCJwOYoYKPQdGcyNJEE3HgU2J86Yku8kvxxSFWyT8H3zToTlHArga4zDO8bpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B81606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:19 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:19 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Subject: [PATCH 0/3] ARM: dts: aspeed: Drop redundant faraday,ftgmac100
 fallback compatible
Date: Mon, 21 Dec 2026 13:09:18 +0800
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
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
X-B4-Tracking: v=1; b=H4sIAH60KGsC/x2MywqAIBAAf0X23IJuL+hXooPZVnsoRSWC6N+Tj
 gMz80DiKJxgUA9EviSJPwuYSoHb7bkxylIYSFNniAzODa5y45q3wzqjNTp/BJtRU9vbZe5bphp
 KHSIX7z+P0/t+bK3ZBGkAAAA=
X-Change-ID: 20261221-b4-fix-ftgmac100-compat-0257adb75e23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1447;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=WlLr1gPlSJk0H37w1yJe3YEtVQ+r1oZc6oUAsjlBe30=;
 b=JZ+CDrg+DENOGBpxFlbSrN1qGSVqQ5ZndGPq+15Pda5fiHWBovWHCkHDWdiIAaUEo4TuXW2j5
 vTX0MdjKFp6B05SxukSCmHOtuCUHkV6J93WH181obrfnri2IAfpBYx9
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=

Companion for the pending net-next dt-bindings change that drops the
two-string compatible form from
Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml (see the
"dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone"
thread [1], in particular Rob Herring's note [2]). Once that binding
lands, dtbs_check will flag every aspeed-g4/g5/g6.dtsi MAC node here
for having a too-long compatible list.

Verified with dt-validate against the updated schema: all 8 affected
nodes (2x AST2400, 2x AST2500, 4x AST2600) pass cleanly after dropping
the fallback string.

[1] https://lore.kernel.org/r/20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com
[2] https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
Jacky Chou (3):
      ARM: dts: aspeed: ast2400: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2500: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2600: Drop redundant faraday,ftgmac100 fallback

 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g5.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 8 ++++----
 3 files changed, 8 insertions(+), 8 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261221-b4-fix-ftgmac100-compat-0257adb75e23

Best regards,
-- 
Jacky Chou <jacky_chou@aspeedtech.com>

