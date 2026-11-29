Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963413;
	b=jL7F7Mu4p4bV8Yf0FKfIfF/TgFMMQFarRUtwfmmG/RWBHwpw2/avV3OzXlQZnv3VHPWC
	 2ULhMqU5tOrZJmuetgmqFahxqiPJ8ReX4i6aeRgqZW/bDq/aeg0rtx98wi0sJcEfkjdwT
	 0DDpho5A5lf/Z9RXr7TOMfgC/WT+6mwXXFhcEuajExSoKC/lXjF9CiHTWUrlLF/8Nuxik
	 2HHHNWr8Qh04bNYHfU5EaQe75j+e0e75gw4sGustZeV1dQrrolRgSMrnXv+UHoOZcTm6I
	 5xr9sZpA0bBOIO1ei+WOw4oevYY8LWvOpKI9Nj9viw56vAovjU7QInptfWpD/QxLZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
	b=sII5s98s9z1WzCZVHUy81Oqk4BRIiKsyT9vRgPH9cGpYKDSK1eqOAW1/C0XV765h/1S/
	 klNPgN5lL9S4q+2O1zO5CxW/yXfmLb5d0z9N42LCprI52zb9IjFPyNIieghikrkYfVJmO
	 sD7HAikDFc1s3njEDW56uNUBF1JCQGur1LkcckxCcrLiZpjVdjPXUjjkYoayK0cN0GWeR
	 ep3QsWiGdR+DcfzWBvt8JbbCckekl35k6X6mVhBrI+HvViEYGrbqMRoXx52nFzMLnULLa
	 ho13Ec+6MO/62J0mYfNoyiE5wjGJnckrsj2yAxfmmpZm01vCu3NPQvI/bKXblIhFcqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hev9dvju;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B025606A32A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B025606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hev9dvju
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so15923336eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963412; x=1796568212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=hev9dvjuqsaH9CCGY8XL20oflCaoeQ+7GfRqPjfUQQjMCpONr+uBH8rO4aiEHa6xZL
         bGItHab7hnR/QlMkP9fyqJsZlbuj7Yx6OLbaR5AgVdF8ZTxGHz/JdmykmekQebdnfZVZ
         tp3r5xWJxb5cNPMjvq3JmMY8FsCMATcnNyHpUXJFWWgC6cLnLhqYPtUf61atwaUm3VHx
         WBUVE9z/ZPBGbm6CUKnN4YoGmnt5QXp+mmivv0SOP2VSChAQXLU640gK5YI3dLTd0UO6
         xgGrTs3V8xo/EuaEoqC9Hm9JwSxIhsWd6nC3Dah/wzPpylKW17X+qTVmPbi6Q4sStY2y
         W4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963412; x=1796568212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=byAYKjzRd4H28YvOQ5LSM6o/vM9B3YEY5Wr1zqNqw/U6mysv1TXU29SCrTy/5sZP4u
         iaaLcoF04r85rOFSQqFvPwGgwhZHYMmuPmYD2m2diTD0SUEvIItK8oWQogYx/KgmbVVp
         Rkje0+PVb5IzZa/JA92u0w3WYpqksPTJpmR+8qI2dxeiXeQbSSjj8KBo+qjJbX1gOFyN
         V3nXWptfVYw1HtmD7nPAiFyq2oCs6THfIKPHVmF07PQcCgUST45ohoGJ1lzUY4uR/eME
         QL3McgBMr29MM8mJSCuEovYNoa8YMfMv9iXxBSrhsbRqQbf0Hbfb2oGWXVvoSH5FgANo
         QAAw==
X-Forwarded-Encrypted: i=1; AL+hErGrB/LEcVlBeeV3tmSd/9Jv+L5OWFMlTJAn44RaKql+mVwIFGWBFetGTL4CijYOvALXNk8j24WVAT3b@vger.kernel.org
X-Gm-Message-State: APuU4Z80f4pt1nm2rwMNk798+b8dVvccL5aJgt4ufPmFJtt0X7dE0jk6
	GgtZOhI+yOd+M7qL66zdx6pwjqonT6JT9ZWB8yUUM3bJWXutYk4W8OlJxjPNsWGi
X-Gm-Gg: AZFdTZdHiD6RkYyhU+HlY2Rl8VFMHvv1LJTs8TpJo+wD+FgC3OWGBcSilVySolC+63m
	Pt0VL1H2F431/OUY3cCKs5sqOqIscHCdfq2J3RYFboGwD4DZ1GnFLtqeIb31dZ1euDmyqO3E2vB
	I9x+yiiDTMzUyikoOiF6N8FNQdYB+UzIs7CcQQbcvzENV4iysUkbjj3+ClnpNf49NnpS1YRCFG6
	uWBah3qOZCciHpQbn4ZIrHfvZ7qnJ2Xq8HWzYM1HioMD6GPmdDTVCy8c3JmLjpHuszn6kaMxy2N
	6NSsvvGuSZVnJMbnqmIkD/RcQtmVzDQpLBWmdSautwQh4zeoo1+dJqMJ71lFyjLW7CylENrMTct
	1Exm2E1ml6qeTK1QnbemCN3SgrQnvp2gpnZ70OmbPhUXZoRsTyF1Z2RHyzZLSFb+IOXbTJIAmSA
	Egh43kyvpSTgtb0aoWrSF+rUaOIQIifyq+SAhaoU6gMOkbEqFBZQ4dGfuGvOsvnX0pzcQfwCpBO
	zg5IU2OmUac01KNl3Yb54BCqTGy83lVEExQRl1kaIrvpDIKxUl9HNd0dE0OI84OdGS7YWDF74vV
	lakp5XffFU0P38mTsiZLnMxFG4CW/fA=
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr22967841eec.12.1795963412243;
        Sun, 29 Nov 2026 06:43:32 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:31 -0800 (PST)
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
Subject: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Date: Sun, 29 Nov 2026 22:42:47 +0800
Message-ID: <20261129144250.3212056-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds read-only NVMEM access to bank 0 and bank 7 of the
SpacemiT K3 eFuse controller. These banks contain temperature calibration
parameters and other configuration data.

Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
across repeated reads and five unbind/rebind cycles. Reads from the other
banks returned zeros. With the separate K3 thermal series applied, all
seven temperature channels resumed reporting after each rebind.

Changes in v4:
- Restore the explanation for excluding the root key and SSK banks in
  the driver comment and commit message.
- Collect Tested-by tags for the driver and DTS, and Reviewed-by for
  the DTS.

v3: https://lore.kernel.org/all/20261122173810.2409146-1-duge1256@gmail.com/

Changes in v3:
- Use an exclusive, managed reset and assert it on detach or a subsequent
  probe failure.
- Use a 512-byte NVMEM space with bank 0 at 0x000 and bank 7 at 0x0e0;
  cover the other banks with keepouts.
- Update the binding and DT calibration cell offsets to 0x1c and 0xea.
- Clarify the shadow reload names and remove the incorrect reset comment.
- Drop Conor's Acked-by from the binding patch after changing the NVMEM
  address layout.

v2: https://lore.kernel.org/all/20261116075423.1519438-1-duge1256@gmail.com/

Changes in v2:
- Trigger a shadow reload before polling FUSE_READY; fail probe on timeout.
- Enable the clock only while accessing hardware and leave the shared
  reset deasserted on teardown.
- Explain why the root key and SSK registers are excluded.
- Use an aligned __le32 cache instead of put_unaligned_le32().
- Drop unnecessary Kconfig dependencies and the bootloader initialization
  requirement.
- Use devm_platform_ioremap_resource() and align the register definitions.
- Enable the eFuse node by default in k3.dtsi.
- Add Conor's Acked-by to the binding patch.

v1: https://lore.kernel.org/all/20261106060525.346873-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
  nvmem: Add read-only SpacemiT K3 eFuse support
  riscv: dts: spacemit: Add K3 eFuse and temperature trim cells

 .../bindings/nvmem/spacemit,k3-efuse.yaml     |  63 ++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  23 ++
 drivers/nvmem/Kconfig                         |  11 +
 drivers/nvmem/Makefile                        |   1 +
 drivers/nvmem/spacemit-k3-efuse.c             | 206 ++++++++++++++++++
 6 files changed, 310 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 create mode 100644 drivers/nvmem/spacemit-k3-efuse.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
-- 
2.43.0

