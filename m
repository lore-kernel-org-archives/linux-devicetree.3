Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352793;
	b=nrwHpSCzShS0hower66gjnzCslzyT7veFahID+4NkQW2EaghWAtt5oh4AgahWtxhljOo
	 G76r9VS729Kb4y77RrbP21SwplAkHY8FcAV26WBDXHSIPpQLIyswWBHBBs1rDFpQSiMeY
	 WvUjiEKtJ3JGQ9pezTwAqj+Gd+znVB96+KMdri+LqsJ/3ZEM/jk3RUba5IJnjKTWAwSLz
	 EK4S1foInYHw/Evu+MqJdKAtcAeabkVpfVJuI/4u6WDXTOqST4+Wox+oQG1OR9NgVM82y
	 oEvw5uJYBxvNYuns8W+v/WkZM3gDrUf4lhKO4emjpmftuPr88jF0k4SzrybQdQd/TSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
	b=qgQMmcuvq58Q6Hxsg9HFRD1MpDGRKOPvTlZ4y/OQc3MCUoJObZhmqONrf5ROfsugRxoK
	 uqCfYzgZhx93XxWis0uA0Dn0OhWrsuU2+BeNpjo6bPBSQIXyjQ20DWKOp2xLoDcGE+/1Z
	 35sM6kNMNYuAdvvIrwt/h83Sf8BJCVitWOivtXVsyxCs1DG4eqNbEZKyMa0n/446lVeI7
	 IisqsrofcHefOjQF8piXH9ccTt8mQmOba0pUg7DE58JxA7Vwv6LCmr8LGh5Mz4IYo+DFK
	 9JdxJnx2Q5U7IS/YmMDTdJ0Uez7iorhHvA9tlOiwyvo3kj9oyP6IrVePLY4FOfB7row==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MjAY3vb8;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C21606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 02:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MjAY3vb8
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cded697ba49so245615a12.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 18:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352792; x=1796957592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
        b=MjAY3vb8irmQjME4IKafSN1khIM4odc7BD0+Oq1GffarOXzPi8Amd3aD4DuyWM/Gqu
         9PCaDc6Vq7XBS6xAtk7oA2TRAmckDnPBip4DKtFDbPBIIBuDh58aKZSwUtgtSHJ4gTHd
         +k1nfJ+DM/VTfFOh4j8S9KljHrbzssMvNb9Kg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352792; x=1796957592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9dcVPTZXE2a7NYqmsLJf8ls+t3rIVvkFqOogJ8NtyC0=;
        b=ZpKX2VIfyTfeyj8xa4oLz9owJeId70wofWPNRXdgaaETu6VwSCAoaCcLz7DXCQlfoS
         lgqCChd+jQtw8P1o9fOWT29nc0OY6ZzCl2a05vNi1/xixDUUjWN4KJ2gEXOMcUTSp8p2
         EPX+7GbEndqMoso4xQ1fKPu/izYLs9K66pvbbwoLpf1AY6Vdbe9LFg+goSnMA9WFh1iT
         9BjPUyRRdJTyW1Rp+cHL2vCqqm106e7vrbqSy8zg6tDajyx9U6hxGMpSp0OoHdf1AASa
         v2Ex74OMQeNJUUHa8C3Rrnue93m097Wfp28lW3A92+LxEkhISprVShFdi/ZwFEEZ2LAp
         EZdA==
X-Forwarded-Encrypted: i=1; AL+hErEMhkgGID8U7tnGxeoxLk8XCsDjnCRseityud/EAV7/q04yqhnIRAL2wRpSrlMNW468pO0mWEkrh5x/@vger.kernel.org
X-Gm-Message-State: APuU4Z+TXwaenScCwEzGWT6cH+81BgtAxoE3HDIB/iQs1qsF99YKcavk
	FJNsOH0347RINdl0kSBusjbhR45sRO8allLOgFPjtxy6/czouK1CSNrLN45CoT8cBw==
X-Gm-Gg: AZFdTZdzlBm5K2OEmCic0Nwe9CufVUOx8j2xVSdlDA1VrU8AgMIxkWY3Y3MLEjAROTz
	jeUAJFdWqfCDtAwRFHYrsuhbcWboc8GEgFKbu4OucQ9eYu3FPh8cEhllNn3a2VsWYK9DD+NQPTE
	+kuNY340ult9WPZ30OU0ksbj0tcsTrpdg30X9z0A1OAma3YzLluXo80g92MvSBgBoq+64u8OqdF
	kuJ1YZf8p4ZQ7ILEYHdRvsDfW1PERXZ+kDADqMxap/mm5kJgyntSDGUFOmxr3/bVxqnVaswq0x9
	XRjJH5qjohEXkJaIZF9yrhgWiKJeYu+qUtGiCEyVQiJrLC5OKny9k37BrENeXAClTtSILKbZJME
	+4VbTbARrnD0kljCIDxiKjP7w/jd2dxtTNlF5HbGjuioikAGbskqbnrDwutXMHJMuBybBNIXTxB
	HvZDlidxoVQr0Fx3CD5fZHpuFQAxVl48na0gPyznf/LRseJv82RUhaBK3ZxPQ1RaJWM6WemymRa
	CqAoNkpLPlDp6SSGflsz5VvA2h82Q+3Tk057rz+ilf6za3piRIBIpGdx0bNErU2XOBHxI4hySKe
	9nOdUT4jgJ+j4YPsuqaP/gP6hoaA6IQBfnpGnM5FSFmXBFvsHShrQ5X/7kxC3GvmBkeSXGr3qDg
	odFHZ
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr482002a91.37.1796352791763;
        Thu, 03 Dec 2026 18:53:11 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1237dfbafsm395611a12.24.2026.12.03.18.53.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:11 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Johan Hovold <johan@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH 0/4] usb: of: Fix root-hub raw port lookups and graph handling
Date: Fri,  4 Dec 2026 10:52:38 +0800
Message-ID: <20261204025243.807657-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Hi folks,

This series is targeted at usb-next (v7.5). Note two -next dependencies:
- During auditing for patch 2, a port-numbering mismatch on
  qcs6490-rb3gen2.dts was found and applied to qcom's -next branch
  (arm64-for-7.5, commit eba979cb2d94, [4]). Since that fix is queued
  for v7.5 rather than v7.4 fixes, this series should go through
  usb-next rather than usb-linus (and stable backports of patch 2 also
  require eba979cb2d94).
- Patch 4's hunk in drivers/usb/core/usb.h relies on context from
  commit f7a3812c85c4 ("USB: hub: call ACPI _PRR reset during port
  power-cycle on enumeration failure") in usb-next, so it does not
  apply cleanly to usb-linus.

On xHCI controllers, HighSpeed and SuperSpeed downstream ports are split
across two logical root hubs (primary and secondary HCDs) that share a
single device tree node. As a result, a root hub's logical 1-based port
index does not always match the controller's raw port number used by
device tree child nodes (reg = <N>) and 1-based OF graph ports (port@N).

These issues came up while working on M.2 E-key USB power sequencing
support [1] and downstream port OF graph bindings for USB host
controllers and dwc3 [2]:

- Patch 1 ignores OF graphs with port@0 or an unnumbered "port" node in
  usb_of_get_connect_type(), avoiding false USB_PORT_NOT_USED markings
  on legacy dual-role and 0-based snps,dwc3 device trees (as discussed
  with Neil Armstrong [3]).
- Patch 2 adds usb_of_find_raw_port() and uses it in both
  usb_of_get_device_node() and usb_of_get_connect_type() so all root
  hub OF lookups use raw port numbers.
- Patch 3 stops skipping secondary root hubs in
  onboard_dev_create_pdevs(), allowing standalone USB 3.x onboard
  devices without a peer-hub to be created while keeping dual-speed
  hubs deduplicated on the primary HCD.
- Patch 4 checks that a newly enumerated USB device's VID/PID matches
  its device tree node's compatible string and warns on mismatch
  (which will intentionally flag a few pre-existing mismatched device
  trees, such as verdin-dahlia, mt8390-grinn-genio-sbc, helios64, and
  meson-libretech-cottonwood).

Patch 1, patch 3, and the OF graph raw-port lookup in patch 2 were
flagged during reviews by an AI coding agent (Antigravity). Patches 1
and 3, as well as this cover letter, were drafted by the agent and
reviewed by me; patches 2 and 4 were written by me.

The series was compile-tested with W=1 across arm64 (USB=y/m,
USB_ONBOARD_DEV=y/m/n, USB_LEDS_TRIGGER_USBPORT=y/m/n) and i386
(OF=y/n, USB=y/m, per-commit), and runtime-tested on an MT8195 Cherry
Dojo Chromebook (with pending driver and device tree patches from [1]
and pending USB hub / Type-A connector device tree patches):
- On xhci0 (SS raw port 1, HS raw port 2), onboard-usb-dev created a
  single platform device on usb-hub@2 (parent usb1, usb5e3,610) with
  both 1-1 and 2-1 bound and no duplicate on usb2.
- 1-1 and 2-1 matched usb-hub@2 and usb-hub@1 with no compatible
  mismatch warnings and connect_type=hardwired (removable=fixed).
- External hub ports (port@3) and xhci3's M.2 port (port@1) reported
  connect_type=hotplug (removable=removable) with expected port
  of_nodes; unpopulated hub ports reported "not used" and xhci2
  reported "unknown".
- The port0 != NULL ignore path in patch 1 and the standalone USB 3.x
  onboard device (without peer-hub) path in patch 3 remain
  compile-tested only.


Thanks
ChenYu

[1] https://lore.kernel.org/all/20260916075745.3549953-1-wenst@chromium.org/
[2] https://lore.kernel.org/all/20261014082037.1774672-1-wenst@chromium.org/
[3] https://lore.kernel.org/all/03375a31-0ac6-47a4-b0dc-6327080e1622@linaro.org/
[4] https://lore.kernel.org/all/20261130113021.611298-1-wenst@chromium.org/

Chen-Yu Tsai (4):
  usb: of: Ignore 0-based or unnumbered OF graphs in
    usb_of_get_connect_type()
  usb: of: Use raw port numbers for root hub OF lookups
  usb: misc: onboard_usb_dev: Create pdevs for secondary root hubs
  usb: of: Check compatible string of device node

 drivers/usb/core/hub.c                   |   3 +
 drivers/usb/core/of.c                    | 123 +++++++++++++++++++----
 drivers/usb/core/usb.c                   |   8 +-
 drivers/usb/core/usb.h                   |   8 ++
 drivers/usb/misc/onboard_usb_dev_pdevs.c |  26 ++---
 5 files changed, 124 insertions(+), 44 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

