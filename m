Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436219;
	b=N4tIsoeK6+4iHJ9sv7/C6ATNeUgpHhYadAoU+jncQKVRzw7osnX1ofdaaGU0BThp0gXq
	 MfXzpxGQZAcNTzh+kJtHVCECc2GQ2WeRUD8SX6D8Qy7+YppbPRw/mzbuZj1RGvLIMW/8B
	 mAQ31gQh5ny05VymWQrtUJSd4x8Z5ozT4jgmdNOiAz6vxKKmO6ZbsLP3256jtEHpVXQva
	 MF9ivcsnJ+hxOK+L5PMrudJc+KEwijn/idZ1Uro/QOTSMqYOCAvZzP9CaGRr44e3DvHol
	 QETEsER3Zy5EFvWE3AtLz/eGOLdgs/txaASBzU9Ec5CZNugLCHVbw1yo5nKlKYBJunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
	b=eqk0NWHqAWKEO67Qk0Br0Q/ie+7jIprxsmkIUzv1Q/edP37Nvrg8GG9MlPm9H8drXay7
	 Idzm/4h1dY+JwIntfJIzl3dEMtxSaTNj9jdJaguIaSZaoG1B0KKO1d71khNIY09Wo8vPO
	 rTRiJvYgD0FgZpbRafAtJPUMQd6ux2Xy4Mgj6QqQW8I6OBu3yTXmG0mYKXZZLWUITNnlm
	 HsQYP3MRn6g9AMyMklMTAFGf+7DoQw0XB1+tYHXMpNVRQ0dVJKdc4hL5Rcb3pyHpMavWz
	 Awr1lp+M61MwvQIQ+TaMBa1Z+z11/2t7VeOn35TC0Wtz450t+TEysNNaL862iNrNOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXpUzKw0;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F09A606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F09A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXpUzKw0
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1851432e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436216; x=1798041016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
        b=mXpUzKw0Ko7Niv9umMyCE6guWDn5jL2QN5rjvRzk0p1CTsN/mLKfN44PRQWprywg2f
         3H0vB/jo+Y8NEjBxeu+NiWeIfBq+plQ2hxaqtIejHP8N5KorIeDsnJDQTSknmWfMFpmg
         OX+Ve8scjnhdeDZ51Xvboq4TDgIIe9nB1hkyjWeh/YUseXb+clp1sAJs73/K7qZtVxfh
         SSxsnCwMXAb9OOckDug2WDyaMnLVM17X5uSb59ZXKww44ZWTK/2SMuFWhuHmOkSPu1nM
         kvh2/+kG9LjptpGqtARQ8WqDy7k/AWu6D9oYqJzXI8c4gSgPjPySg9SZ6Gbifupw9MB7
         l0Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436216; x=1798041016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
        b=ZE283zKXupxWnnU7uqPMHS4etiDGw8b8wiamrs7Z9GTqRW5qbxjISh4f+Xu4+A1vuw
         nqPBTZ1SihEWrjTk/cwPecQ3CWu13p2AdaJuQmiR+bBxN8jEqAtWOKAtIUwhHsaK2+yE
         NkMx4pzgfXy5yVMVF0780k75abYkIQLPvwqXi5d6hqoYFUxgTnnEbkzxNFnNutPR0EQQ
         mwxecfAy+02rapgreohXHxY7PuCp7bGF7ecUzA85s8ev+7eNiozPdwcOgn+x8fbWLBWp
         SwyDv6/GUdCJxOi/jPo+YyPTX5ZoO3mF97qe4/pXL+6LkV4uhqdG1Zqf7ud9tcnLp1l4
         z7cQ==
X-Forwarded-Encrypted: i=1; AL+hErGMHbg99XuoX1yCPne/buc6jJRWjH71vD1xOAmBCAiZZnROlvweBHwpcH90sUAqAIM27W+iu1JVoBed@vger.kernel.org
X-Gm-Message-State: AB4q+uFAgiq8361tv/F5ctrwrHdiqVZ+IY+4AtVagFbNXEDDHpjy2aGr
	w3acd004IfF2QoRdDr2bE7XpsBvmQpffis3QDyfXw+NgSZXzKToLNs6Z
X-Gm-Gg: AZFdTZcLOYKSzPjrOwCyYmhcYpnNuJ77kSUN9xghtbsoxUQwHzW/zmKdi68IH4VmOlj
	7m9Ip2uS8YId89jkrM3VnjIP0wXe8uA/VexfZr1u9mXifdA+59eK26QVI2yWgpP8zuDJLtJ6VhF
	hs7eQQ/g8EZ/2YTNSsz1Wl0EDzHz0l3JKz7aOmoV/jj9yut7b0g7a/RnsHNgVAjKWnaMo62Ur/t
	BihnXlMc3bOXKJBJuV5zHNxpUcrUXCP1JZShG0u5WwQEwYNeowDZOGclcTbvfNK/KrEuYv/oP7S
	z7DS+4U2XANIH+/6hSC6mVvjeV5uLmJ7gurKS4+16PzNe3SioP7Z0kvbzV2KLSiSji7KtjK9Klb
	2QX7tYhJb1iI96Yn27F3rdK7zXtMfh/LnJ3lykMcslKsQYfbmLNulfa2vZRIQ9lF6djW1XWwoTV
	cCWPHH/Ism5Vcq1YTPYhLhdyDIJZali41hMCME/SCzuMMiautzD3BmopHdxqzzIZk2KCs3eweCz
	iNOYqdwIHrd6tKjliHsCDSWLU/ep9L0f87jM7kt617Tjc6hCBZK9HxQU0NZ4zpevlfJC91goue6
	JmsqS6nv4VKkiNrNag/rywYRBKUG6LYbLz93TKHIP9akWU3cON92NmsKAYl/UAlgkjqnpeBnE+Z
	//2NPPnqG+r+DudpFSyq1F2WMRqFNNRg=
X-Received: by 2002:a05:6512:1148:b0:5c1:b29a:1ba3 with SMTP id 2adb3069b0e04-5c54dd1ead9mr927689e87.29.1797436216081;
        Wed, 16 Dec 2026 07:50:16 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:14 -0800 (PST)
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
Subject: [PATCH v11 00/13] drm/tegra: Add support for Tegra20/Tegra30 8-bit CPU interface
Date: Wed, 16 Dec 2026 17:49:43 +0200
Message-ID: <20261216154956.405944-1-clamor95@gmail.com>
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

Changes in v10:
- added driver check into mipi_dbi_bus_shutdown()
- switched to PIN_VALUE_BIT and PIN_UNMASK_BIT macros
- fixed drm helpers in encoder_disable calls of dsi, hdmi and sor
- DISP_ALIGNMENT configuration moved into DBI bridge
- added bus flag checks into rgb atomic_check()
- in dbi base_color_size and disp_data_alignment are determined in
  the attach callback based on bus_width
- dropped nvidia,contiguous-rgb-pins property

Changes in v11:
- tegra_dsi_get_state() dropped, tegra_dsi_state is passed directly to
  tegra_dsi_configure() with co-responding adjustments
- fixed mixing of clock and data polarity
- tegra_dc_stop() and tegra_dc_wait_idle() add to dc.h
- tegra_dbi_stop_dc() dropped
- disp_data_alignment hardcoded to LSB for DBI
- move BASE_COLOR configuration into RGB
- documented port property of RGB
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
  dt-bindings: display: tegra: Document Tegra20 RGB port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  drm/tegra: rgb: Parameterize configuration based on bus flags and bus
    width
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     |  97 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  29 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Makefile                      |   2 +-
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 270 ++++++++++
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 241 ++++-----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 121 ++---
 drivers/gpu/drm/tegra/Kconfig                 |   1 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 508 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   8 +-
 drivers/gpu/drm/tegra/dc.h                    | 131 ++++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  54 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  95 +++-
 drivers/gpu/drm/tegra/sor.c                   |  64 ++-
 include/drm/drm_mipi_dbi_bus.h                | 148 +++++
 19 files changed, 1570 insertions(+), 293 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

