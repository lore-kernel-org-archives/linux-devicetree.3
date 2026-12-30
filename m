Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627397;
	b=2jnFOaXNQOpIY2Yga/jAHGJ6Bo7Hd//iMPGSVMLTMAk9wTRbGBFHloGMbDGXpsORF+YK
	 Wo3pwEtvqzbb14EzDU6yYY+Ph9WmAecR649YYUrix2zY8cyts27C2dpHTheukMT5jkvpk
	 2wOot4kJVU+MzdshOV0XvRdN9HykA+65VlAQtYUEhDYGXNTr4GV18Cn4wo1YRAnyhn9ey
	 Mo3abHjJL2+mAgsznGdbxExlZI5Vwazr3/0FENkXPmrRRGBIhvDAFmnjahSuxHV/2BbpU
	 S+lkQEgPIl9vXVyGpsoK1p4ZdTR2wlltJvv3G7S6GEImcfdpf7FcVMmtGQYruyksGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
	b=jieHqt/j57/A4bt3Ugbq86dTOUC6/ofoSpx2w0JFA9RInspmeRK6FxSBZc/1xWQn+z1t
	 UAbUsUFDkOKRyK4y3cAfQlulxJ4bF9w53C7GVbMCCpbOvMIsd+TO0j+vHU2jfy5JfMSIc
	 Cje/uiFpHs91uQej115WcmiBoUSPnXBNUXAus+RWpkqkPC0qqX9hNItuESTrhin/HfeMU
	 w4hJOPaeLNaMYD6iu7UA/FQx4LguGiT2uBTTJLIipjF27Yo8cRR2cU1Dtkc+nIBt4U6EP
	 YSP7x8HsNykjrhOozie5QmVzHyEpyLJcMMmI1Nh///kU8//kVNok4J2cc4hkIotWz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JPzTcEh2;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D33606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D33606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JPzTcEh2
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so809830666b.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627395; x=1799232195; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=JPzTcEh2etFozDZv2nvBeH3AGx5KnuadKVEvYKHnL4C4oQ8i4SLKUDcuP7OIkj60bP
         a8Sddv2IRe5CO/aeDx0wor6PbNBZ5yfRTupwEvup7NR6ein45VDOnXnAgcCaQvW70lWe
         9El52YzCoE3Rw20wEmS0iyF5jWipGcHxqB3OP6bizPn7T6erHFgI896yQQac4aZtDk5R
         Fz1XBZr93bdwSMK9zhp4/Uo711YoHgHFcn/p35qvuSPH47Bpq6AC05xWSBpZkY2N0r5Q
         Jq6UQl7tOpByI0zlOtYsz/lC3J9D4igWn3V/9FQ+MfomkwptY+53R6HMJ/pZicvik+DK
         XDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627395; x=1799232195;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xWOjMNUsAUZFUge0jSdqMEX1lM3gK7cm/wf2s2M+00=;
        b=jNNsHfQOnj6cUyyt9waCh3geExsoDWVv1A0eeoCPhCyb11ZIKKdMU/ZGR2Ff0rqkGI
         lFB/CkYUtFy57UsFVDsPfpIgdRl96LTz4AMdGvv4lJryEH6Q9fZtc2x7fnV3wJu+wzp5
         py7cRKrL462WDEMJB/DRjEqRziM8sYZNu/Edyou2wODhugSJNDZk3HfgW0PPhJN05PQ5
         OH9VwCdEGeCoZYMp3jZtgzMs7it32jBIz8rK9rhT9wgc0ua9B2VKHJKz2mBWjy4ra0Qu
         lDPOJkHKqBSHWievYyoP+uNVJOKsa44Dxen3BUHtRNKxZsrGg8AZGIrWL5vcnf/6sscd
         pRpA==
X-Forwarded-Encrypted: i=1; AL+hErFd49xMkCsuQ1tm/dngetpE4rm9MVhoGK4yHs6A1KoOEBNtkxc71sInRWwGZtym/itp/fxfFFkIeYtQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEwAaIzXdqYdPVTfiVpctT2NnHcrzpUNwo0n0d1/eZA1y9BaV6F
	tY+o8y16HJWYa6yvOB/bwM+a79paUK7oMyKRU1PlLCu+5Kx5jJ8PIEH5uLj9Jg6tiFo=
X-Gm-Gg: AZFdTZc6zYUE67PT4BFvhd2iIi6hnTSMFQOFaD5iVsLaJUw7EU+aQHIo4ZxvMKvCJuM
	HbH1+gmCyTO+WV7FlgcADqdYRE3ZW9M17GLDuSsg+LsZ1VJ6TexX6LWqSlGee0jb+GhhFMVuGdi
	9cAsXwjLyUmPz4qQRxVjEu8WuUNJhdVFLIqz38NVUC1/6fDZQ5l4XEXjXJjoNvz6KXuNsoTYund
	cE5II28Bay3NsVtjqf8j3C6OZ8m+ZePYrkyhQB+DEikd4T00je458giZW0x61hLJqXmfH57uJl8
	PInnuWRJtoAw8xndlu1xvPXsMkE1Nw4vs48m2yv1ZDSYOt7Ec4XdcqhiopBIsKeMSgX+MOkPO9V
	qSrkDtdEmDeMdXo1JT1iKgqeZbaS309afhpqhcIFnzcM0DDBWGt/em8gLpi3DCd74DL41eL8a9P
	dy2n6xtrYMdhegcIz/oobZoLB0+L6hxdItPPASGeZt442XMYw11wtiHPnYLvsUcZrPLgIYmjooL
	v3IyY5C94JikRqzb6ASOQSMPJCtizchHlH9nsKixR1Phhx70nmLnI0bKYFNtzYJnO6j8MDvz5uL
	RjHGfZ+TYIMyZhz3qeVZ6BbJU4hC1ToOxBvK5hGW9J0BZHEU36AdUE0HPobLyLLIexffguXpda1
	zt6GJm0y+ESBDfG3hIadwVWzeODwBuiKDqahq/tA=
X-Received: by 2002:a17:906:730e:b0:c56:7aa7:b4ba with SMTP id a640c23a62f3a-c59ea5fda49mr1353039366b.6.1798627394965;
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Wed, 30 Dec 2026 10:43:05 +0000
Message-Id: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADrgNGsC/02Py27DIBBFf8ViXSoGBpN61f+osuAxJEiJScGx2
 kb+91LcRTYj3ZHmzLkPVqkkqmwaHqzQmmrKcwvyZWD+bOcT8RRaZlLIEdrg7mJ/qPB7rNzLqLx
 SAoKSrB3cCsX01WEfxz0X+rw35rIvmbOVuM/Xa1qmwaB0XrsIHmRAbw9jIBVQx8ZEYw6glAxBI
 3t2aWrdRCrucLfIhXj/y98woiATQEQzrZL9SZxTXXL57gVX6Bb/hPG5ywpcNKIARA0iaP1+SbM
 t+TWXEztu2/YLpaEJmCoBAAA=
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2

Add DT bindings, UFS core quirks and MCQ helpers, and a DesignWare UFS
glue driver for the UFS 4.0 host controller on Google Tensor G5 (Laguna
/ Pixel 10 family).

Overview:
- Patches 1-2: extend ufs-common.yaml for per-queue interrupts and add
  the google,lga-ufs binding.
- Patch 3: fix UFSHCD_QUIRK_MCQ_BROKEN_INTR to also mask IAGES on the
  main interrupt line.
- Patches 4-9: export MCQ IAG helpers, widen hba->quirks to 64 bits, add
  quirks for IID=1, AH8/DME serialization, and AH8/SQ-abort, and add an
  mcq_set_irq_state() variant op for host-managed MCQ IRQ teardown.
- Patch 10: export and parameterize ufshcd_dwc_connection_setup().
- Patches 11-15: add the ufs-dwc-google glue driver, Auto-Hibern8,
  runtime PM, 16 per-queue wired MCQ IAG interrupts, and AH8 controller
  power gating (with M-PHY power gating left disabled).

The companion arm64 DTS patches (lga.dtsi and lga-pixel-common.dtsi) are
split into a separate series because they depend on unsubmitted Tensor
G5 platform patches (power domains, clocks, interrupt aggregators,
pinctrl, and PMIC).

Prerequisites:
- "scsi: ufs: core: fix four clock, MCQ abort, and EH bugs"
  (change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v2). This series
  is stacked on it to avoid merge conflicts in ufshcd_mcq_sqe_search()
  (Patch 8) and because Patch 6 (UFSHCD_QUIRK_SET_IID_TO_ONE) builds on
  and functionally needs patch 3 of that series (lrbp->iid in REG_SQCTI)
  on the abort path.

Testing:
- Boot-tested on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer) with the
  companion DTS patches.
- Verified with checkpatch.pl --strict, W=1 builds, C=2 sparse, and
  dt_binding_check.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Collect Reviewed-by tags on patches 1 (Krzysztof) and 3, 4, and 15
  (Bart)
- Patches 1, 5: move per-patch Cc trailers below --- (Krzysztof)
- Patch 2: constrain limit-hs-gear (maximum 5) and limit-gear-rate
  (rate-b) in google,lga-ufs.yaml
- Patch 6: add Co-developed-by/Signed-off-by for Konstantin Vyshetsky
  and drop redundant parentheses in ufshcd_upiu_iid() (Bart)
- Patch 7: credit Bart Van Assche as author and rebase onto the updated
  prerequisite series (Bart)
- Patch 8: hold ahit_mutex across disabling HCE in ufshcd_hba_stop(),
  set ahit_skip_restore before unlocking, clear it unconditionally in
  __ufshcd_configure_auto_hibern8(), rebase onto updated
  ufshcd_mcq_sqe_search(), and Cc Konstantin (Bart, Sashiko)
- Patch 9: document concurrent core calls to mcq_set_irq_state() so
  host drivers serialize them (Sashiko)
- Patch 11: honor lanes_per_direction and DT gear limits via
  ufshcd_parse_gear_limits() capped at UFS_HS_G5, and warn once on
  Rate A (Bart)
- Patch 12: honor ahit_skip_restore in ufs_dwc_google_ah8_unpause() and
  move link-startup unpause after REG_BUSTHRTL (Sashiko)
- Patch 13: keep aux clock enabled on resume failure so error recovery
  cannot enable the shared IRQ while aux is gated (Sashiko)
- Patch 14: register a CPU hotplug online callback to restore per-queue
  IRQ affinity across system suspend and CPU hotplug (Sashiko)
- Link to v1: https://patch.msgid.link/20261226-blazer-ufs-v1-0-b40144510d55@linaro.org

---
André Draszik (14):
      scsi: ufs: dt-bindings: allow multiple interrupts
      scsi: ufs: dt-bindings: add google,lga-ufs
      scsi: ufs: core: mask MCQ IAG interrupt with quirk
      scsi: ufs: core: export MCQ IAG register helpers
      scsi: ufs: core: allow more host quirks
      scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
      scsi: ufs: core: add mcq_set_irq_state variant op
      scsi: ufs: dwc: export CPort connection setup
      scsi: ufs: dwc-google: add Tensor G5 glue driver
      scsi: ufs: dwc-google: enable Auto-Hibern8
      scsi: ufs: dwc-google: enable runtime PM
      scsi: ufs: dwc-google: enable per-queue MCQ IRQs
      scsi: ufs: dwc-google: enable AH8 controller power gating

Bart Van Assche (1):
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml   |    3 +
 .../devicetree/bindings/ufs/cdns,ufshc.yaml        |    3 +
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    |  187 ++++
 .../devicetree/bindings/ufs/hisilicon,ufs.yaml     |    3 +
 .../devicetree/bindings/ufs/mediatek,ufs.yaml      |    3 +
 .../devicetree/bindings/ufs/qcom,ufs-common.yaml   |    3 +
 .../devicetree/bindings/ufs/renesas,ufs.yaml       |    3 +
 .../bindings/ufs/rockchip,rk3576-ufshc.yaml        |    3 +
 .../bindings/ufs/samsung,exynos-ufs.yaml           |    3 +
 .../devicetree/bindings/ufs/snps,tc-dwc-g210.yaml  |    3 +
 .../devicetree/bindings/ufs/sprd,ums9620-ufs.yaml  |    3 +
 .../devicetree/bindings/ufs/ufs-common.yaml        |    6 +-
 MAINTAINERS                                        |    2 +
 drivers/ufs/core/ufs-mcq.c                         |   80 +-
 drivers/ufs/core/ufshcd-priv.h                     |   14 +-
 drivers/ufs/core/ufshcd.c                          |  105 +-
 drivers/ufs/host/Kconfig                           |   12 +
 drivers/ufs/host/Makefile                          |    1 +
 drivers/ufs/host/ufs-dwc-google.c                  | 1013 ++++++++++++++++++++
 drivers/ufs/host/ufs-exynos.h                      |    2 +-
 drivers/ufs/host/ufs-qcom.h                        |    2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |   54 +-
 drivers/ufs/host/ufshcd-dwc.h                      |    1 +
 drivers/ufs/host/ufshci-dwc.h                      |    5 +
 include/ufs/ufshcd.h                               |  117 ++-
 include/ufs/ufshci.h                               |    6 +
 26 files changed, 1547 insertions(+), 90 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-blazer-ufs-c2f3c3301d32
prerequisite-change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v2
prerequisite-patch-id: cad50be1b524e5b6f5c3c198529da03e76d0522d
prerequisite-patch-id: 2ba70c7bf343eeee412c0df0263b03d7ba40bbce
prerequisite-patch-id: 9e1161e69a84ce54a58cb3b101644ea2ef346d88
prerequisite-patch-id: f4c19b9ae374bfa88d58fca0d5657c9fdfd14f9d

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

