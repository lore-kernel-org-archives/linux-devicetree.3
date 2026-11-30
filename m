Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038938;
	b=xLl8MxNctI314zcA3mcJE6E40HTkb5Pr8RSNfl+SvqDn5+aJro76sWznXzF4wxjAVdV6
	 gBH9D7SrMZ65PJZ/qgpn4xgjqhb97hmniSV1ZEnGfSP2lomHF/auS/9a/JBwBLKlg46NM
	 irw0SbIJa4vItJN3HpuPDOHtxYNYpRb9LYIIqzavpxLUDPkd0StO6flmg+KNWE8KWOaq1
	 4nvAG/1g80b6FRi1GAuI7vM0xoev0rEFheVH9K/79X2er90q3ibYd0yETuigYVJonG9YE
	 TOVSaPlQqd7904DRDOy3x5T6d/I8xx9LWLJvoyodniBkdnrWo7ppbh8Iyrch3LEVKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hs4JbBakgyYDlq4CXvnrleLTPCKiDcmj9n945qMJG/E=;
	b=dhBc5/4R5ZolLj5iJ0RHehzUCIub9+ZQnQbVPqTReKMWnL9ADhrLaycdvVuAXK36S777
	 wxqDmzhtMK12bbVbUfciGVfBjirfkBnAHfzqZvB/YBCcikXUEDW/G3ohOfn0g4degsJxi
	 d7Dy7Xv/oh+uVMuDUTU9BTBF00l9fkI6wZOpohd1f0bSFJu9EOWPUFo3bcT/aGH8dVAbb
	 DwLsK/6lzk5PrgRDFPvyRv7JaZkuixtqj6nEgQnEIXFML3XjAyMSiBloz1ew+e1OCvs0T
	 3wUuu33/4mAXU/anf3jZLhf/5Tm3d2WRcRH1YjwvtZDvb1LzTUYmtM0tVhK/s0D+V1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E87lmd/l";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7635C606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7635C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E87lmd/l
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1279719466b.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038937; x=1796643737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hs4JbBakgyYDlq4CXvnrleLTPCKiDcmj9n945qMJG/E=;
        b=E87lmd/lhuOVuioc08ojpj0kiZrzEX18ARphKUmBKy6W6kCTJ6OHMikms4uz9SxQiq
         sAZCSVps95MMKXYrF770a48qaMQB574qCNXLW5NTdJKxehUmIqHSGvO0NWmPNWdlQLP/
         YZr+GP+1da2S9VkYDSlGrN0oLuBMKo/ExcssJlvs85PSTtIRRY23ZuJ+YVwbDIozuoHa
         s+s3g6VoN+aLYwx6VR22F7qq4nO1OK5nB7GlMTtjPdChu62a0lal2mMklrNjE4z+w7/z
         xKq0gAkTq9qx0D/MTrKDb2S0sA2Pyg/Y4XcoMvTllj6jiMZbZ4xnlXLMON+hqST+7g+I
         8EuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038937; x=1796643737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs4JbBakgyYDlq4CXvnrleLTPCKiDcmj9n945qMJG/E=;
        b=KXrK+ccJl7X17+yYBj/U7TsvXoF1dRFmNK4B7Od2tsxuMHTtxYlRWVFoB20DcGayx1
         hJYqLt1Ven5qfkM+uNDgVtRgnkOcrx0k/nongEjFfctaADK/15a+W5UGQ4H/OO7OhGFr
         TvUWoMfsr/cclCVQ7fiWPSelZHJ2PLwMO83ne/Sh6h3c0Awl2PWg6gqEr7NwvUQLPAjh
         uqS6jcSd6hCU8uDWDtdodsweoPzoNgM+rVJFNc43RNshOreB1gMNf1nJiFyijQIl+xRd
         Cyh/IbiztyZLXwK6ebaE9dofsdqbv0Xh6HwyS+hXrKt9+OuGgWTqsdkKdwh31LB1JBdh
         hciA==
X-Forwarded-Encrypted: i=1; AL+hErGkguEkAVuAKlPaJ9yzfYIhHkqnnwFqgLxRPsdeaCDlUdqMo39/y9hlK+uFCxI6b32XwsxAyETdQsIS@vger.kernel.org
X-Gm-Message-State: APuU4Z9CKPyp+jq5LJM7OJ5euj0B/HTYzZu5Mg0FQofoi61pfeW1YH2+
	L6u9pV1yR7tHNQkoG57PGFOJFOMO6m8tc0QDH+8u5e5NI+wMOS9FpFKz
X-Gm-Gg: AZFdTZd5z5jwtfvKjIFblPiJA0dEBzD8YqbBdUvMg/hL4ToO4ca3aKowWpZTJ/H3N/H
	r+N2sr9DmKys6NOBd64LxNyqQrWIgfHPpJE5EP7dUoun00XaA3A6wiQHiYi4X9OTpiVL7cLmyho
	BfwCuoC45uCKmBLnnWIazkin0mq2+PGGjJcne0yXXqIpkSrR0ce6LBN1m99BNtA3cL1lGYf+wza
	ZiS81uNfOPUIcD5zuVTyu+4IQREHo1Bw1l39hSPwWy2LN7J9+WspXqDmeInbmuvvnMQKSOrsl9J
	JO50ay0Wp/KCrQ2HPZ1WmWroaeyd/vWeBuxw5sPC8FQZebweEEBxKLlODqrSjtv6TzHaPmBvmr0
	fo70PVUSeerZ5Z54NVTv3Z3MrUps3xfjEkNEiSMXNQKWPYuDcM8eIe3S5aaqBqQQ9FCkmtb73jk
	MULD7X0dcEZb9pNLItPICr+UhCLrqFXREITqQ/c7VZgcTaMLRG8iIKUc5XCGbUmNyxRzJc2eru4
	yuThJPX4q6DEXORc4D+uFjgHGKp3Wt9hk/I0F7lcwUHd9EEYPIb05gz6igY2ERtmhCIUoajBX71
	JHtJ9wFdre/3qxocu0rBESFKWU/cwVbkLZIM4uJ8+igQfpLumOlf+QqTSwvDy1rP0JYneUa1H9z
	ccgC2gbQMRQ==
X-Received: by 2002:a17:907:a890:b0:c50:9432:b7e3 with SMTP id a640c23a62f3a-c513aace654mr2938695366b.42.1796038936825;
        Mon, 30 Nov 2026 03:42:16 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:16 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 00/13] drm/tegra: Add support for Tegra20/Tegra30 8-bit CPU interface
Date: Mon, 30 Nov 2026 13:41:41 +0200
Message-ID: <20261130114155.72920-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
that closely resembles the MIPI DBI Type B protocol and is referred to as
'8-bit CPU'.

Add MIPI DBI bus support along with 2 DBI Type B panels used in
LG Optimus 2X which work with the 8-bit CPU interface.

Convert rgb, dsi, hdmi and sor to use atomic versions of
drm_encoder_helper_funcs needed for bridge state requesting.
Refactor and expand DC header. Add DC parametrization options
needed for fine tuning by bridges. Make panel parsing by
tegra_output_probe() optional and document optional DSI port. 
Add 8-bit CPU interface in form of a bridge linking to RGB port.

---
Changes in v2:
- convert enums in the dc header into definitions list
- add check in RGB if bridge_state is not NULL, if yes, use default flags
- inverted FLAG_PIXDATA_SAMPLE flag setup logic since default value is set to
  be on NEGEDGE while v1 set default to be on POSEDGE
- 8bit-cpu schema renamed to dbi, removed compaible and set as DC child
- expanded list of required properties
- 8bit-cpu bridge remodelled into dbi interface as DC child
- improve gpio handling
- rework attach to get drvdata from parent
- add panel supplies description
- split panel driver into per-panel drivers
- get DBI interface from the patent directly

I have deliberately left GPIO parsing from device tree since it seems to
be the most convenient and mainstream method of working with GPIOs.

Changes in v3:
- rgb: fix default bus_flags to match original behavior
- dbi-schema: remove compatible from required props
  remove dc@54200000 wrapper from example
  restrict dbi nodes for tegra20/tegra30 only
- dbi: remove unused idx from tegra_dbi_priv
  wrap dbi registration in dc with devm_add_action_or_reset()
  separate dbi into separate object
  export tegra_dc_commit() and trace_dc_readl()/dc_readl()

Changes in v4:
- reorder patches to avoid errors on checking dbi schema
- dbi schema renamed to nvidia,tegra20-dbi for consistency
- fix DC_DISP_V_PULSE0_POSITION_* > DC_DISP_V_PULSE1_POSITION_*
- add MODULE_ALIAS
- swap width and height in panels
- dropped use of init-sequence and gpios
- dbi driver reworked to use only DC to operate pins

Changes in v5:
- added commit modelling DBI bus (suggested by Mikko Perttunen)
- hitachi and lg panels converted to mipi_dbi_driver
- dc header refactored and completed
- added commit documenting DSI controller port
- added commit which converts drm_encoder_helper_funcs to use atomic
  enable/disable
- added commit which makes panel parsing in tegra_output_probe() optional
- dbi command/data converted to enum
- dc com pins are now backed up into drivers private structure
- magic numbers replaced with pin defines
- dropped tegra_dc_readl() from tegra_dbi_pin_set
- tegra_dbi_pin_set() accepts boolean third argument
- tegra_dbi_write() second argument converted to use tegra_dbi_dc_signal enum
- used field_get() to extract pin value
- extended comment regarding init sequence
- nvidia,index > generic reg property
- adjusted tegra_dbi_atomic_enable() to properly handle shadowed registers
- switched to use of_drm_get_bridge_by_endpoint() since panels are auto-wrapped
  into bridge now
- added support for mipi_dbi_host_ops
- added resource managed helper to register DBI device and provided to DC via
  header
- dbi.o built with all other tegra drm files

Changes in v6:
- improved descriptions of new framework
- mipi dbi bus commit authorship was changed with Mikko's permission
- panel commits swapped with mipi dbi panel conversion commits
- fixed tegra_output_probe() for hdmi
- added CONFIG_DRM_MIPI_DBI select into CONFIG_DRM_TEGRA
- devm_drm_bridge_add() moved into bridge probe to avoid possible issues with
  deferred panel probing
- setting LDC pin to V Pulse 1 moved before GPIO pin reconfiguration
- DC_CMD_STATE_ACCESS is set to read and write in tegra_dbi_atomic_disable()
- platform_driver_register() does not error out if driver is registered

Changes in v7:
- reduce changes in the panels when converting to mipi dbi
- dropped of_node_get() in devm_mipi_dbi_device_register
- remove enable()/disable() operations and add prep prev bridge flag
- drop add DC header changes, add only strictly needed by the dbi
- dropped tegra_dbi_iface and reg_entry enums
- dropped reg from struct tegra_dbi_priv, com_pin_backup converted to u32
- interface dropped from struct tegra_dbi_interface and init call added
- BIT macro converted to PIN_UNMASK in the tegra_dbi_pin_set()
- init functions and tegra_dbi_interface structure moved before probe
- tegra_dbi_atomic_enable() split into pre_enable() and enable() phases
  to squeeze interface into existing framework
- DC_CMD_STATE_ACCESS and setting active true moved into init functions
- reg reading moved before bridge allocation
- reg renamed to nvidia,interface

Changes in v8:
- return of_node_get() in devm_mipi_dbi_device_register
- add mipi_dbi_write_buffer_multi() and mipi_dbi_write_seq_multi()
- remove return doc from void function
- replace disable() removal in panel with mipi_dbi_write_seq_multi() conversion
- removed of_node_get() in tegra_dc_dbi_probe() for dbi node
- switch to drm_bridge_clear_and_put() in tegra_dbi_host_detach()
- add check if DC is idle before reconfiguring pins
- restored original tegra_dbi_atomic_disable() operation from v5

Changes in v9:
- store dbi node pointed in the driver's private structure
- add tegra_dbi_stop_dc() helper
- clarify "Set LDC pin to V Pulse 1" comment
- add check for next_bridge != NULL in enable and disable 
- add probe, remove and shutdown directly into mipi_dbi_device_pm_ops
- removed match and uevent wrappers
- fixed function documentation
- switched to imroved PIN macros (suggested by Mikko Perttunen)
- switched encoder->crtc into conn_state->crtc
- switched struct tegra_dbi_pin to plain u32
- added unified tegra_dbi_init_interface()
- added and documented nvidia,contiguous-rgb-pins property
---

Svyatoslav Ryhel (13):
  drm: Add MIPI DBI bus support for MIPI DBI Type A and B
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
    mipi_dbi_write_seq_multi()
  drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
  drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
  drm/tegra: dc: Add elements required by Tegra MIPI DBI
  dt-bindings: display: tegra: Document Tegra20 DSI port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  dt-bindings: display: tegra: Document nvidia,contiguous-rgb-pins
    property
  drm/tegra: rgb: Parameterize configuration based on bus flags and DT
    property
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  27 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Makefile                      |   2 +-
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 265 +++++++++
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 241 ++++----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 121 ++--
 drivers/gpu/drm/tegra/Kconfig                 |   1 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 561 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   4 +
 drivers/gpu/drm/tegra/dc.h                    | 129 +++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  57 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  68 ++-
 drivers/gpu/drm/tegra/sor.c                   |  64 +-
 include/drm/drm_mipi_dbi_bus.h                | 148 +++++
 19 files changed, 1604 insertions(+), 286 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

