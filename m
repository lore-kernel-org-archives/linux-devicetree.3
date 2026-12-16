Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454550;
	b=MpT9gZzTPi9FJ3mXLq8sKwKEzNYNVSXLqs7OPExe1SXupSPWlQQA4AaGpTzy65Rz3mhZ
	 cbjlUicVtze1uYdum+0YG1DcFhGKlEp6bm9sRTGeHEtvKA2FmaRhO4E7v8dJsaPEv+XrP
	 L//OTNQw8s6j3DwUsWAzqEVyFluhUknX6hLIn+G9qgoZj/gnjroudL38btJh0wxjDHqcS
	 B2tSKHqVI3uurhH+2PIJ5lrL6jw6qgD/xuq0ay5xGdCbfpyDXJb+SgxC5vfZxvgZqcE1W
	 jEjJOnXtU+tNmJtXVRjIioybEtgcx0DWrjwHAjS1d9Bs9xdlmtHDfRKFteEn/XIinvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
	b=rf98EcAifhGF4hwC2X8ilS++iC0B91hCfoBj5FDja7WkT8Z8rYEzRWOIvs2Pj1bMTBaQ
	 KJj+sePYFb/U5Og3NTCNtKV8A1SRSk93HN338kLufIHBuZzPnXT5pg8NUkWusCmxB9xrq
	 yKC2gZY233iniKjMZVkiA+kI7u506ZPIOyRWFQH8BT/mYbyoz9fjokllM7Lus/UMJsv3B
	 Z2e8fmgeCEa31fy+iM6X4/ypUyS+BqQ4va70gl/d4OAAlmHzVH/suw2pG1jAekjbCSars
	 7B5rzaKWcb58RsIOGW1718oMib1v/Fg+Det72TFERCgQCXh+DDjS70e3jpI1eEhl1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="QvSfmO/C";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E48606A33B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E48606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QvSfmO/C
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865be8e64d5so1375517a34.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454548; x=1798059348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
        b=QvSfmO/CXMmDoTOIrnJ4kuxSGRcSFyz0FFZLB0wWPMOFZbss8Sv5CteI8mvXyiHkX+
         UuGqCu+TpVPcZu+yuDNswfmocIntplcAmSfdvtcqZ5aGewCi0t8nDb4pNFxnTbax+kAD
         XwwnwFOEve0CQrcSCq+N/1rIBqU/HjOCHWJ8E6UWQP5aNww6G1wamxb8kp3eEK6k9E52
         5SXbVSfK8+rrjg7SFMeJAjd8gqwd7TCO7fHO81Y1JNnzWEn0izDjyfQ4H0amhzVMxmOz
         OUacJN3Ehao5TBJ7aCDA3aQ17+fj0mhKD3VBxoaw/B9irWC4GznYKjOtHMaCCijw/8U0
         +VqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454548; x=1798059348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BSQmnuZitRFBWVltjNcZcgOr/OR6fEl8/+4NBzQUCu0=;
        b=fEbEF/qOAGRAu5ZAuVLqWu+s02Rzl5OCIIuI/RYF6E4kR5WlPaK1pTbCZ86GvvkMmW
         vOH/vVWePTaUj1AoOXoPAC6ACAYA7M44vwCLRSysHTR1ZK5CzRdekG2uqgOCAL6dyVCh
         tMYQ832/cYWA8FPzFA5rTR/+M/ENX7R7+88Tgk66iMphdIhJJ8IHDdY4JC/MuG8TcP5f
         INqbGLODCN+a5vwawwmqzVoyBnPaE2TBYHkhBu9uf5YTUryj+z0qns55L6gGOY/K0FO1
         SeS2gcq0tIrxI7u45i0TDJQl1gI0RIO9Svy2gaDd31mmWgpIRJjXFP+RHMA2ML10L5aR
         lPgQ==
X-Forwarded-Encrypted: i=1; AL+hErGwmeMLKLEcnBQ2JyKD2eOpZF4p/5UewwOzsQ5Dqxgvk8cQhoLIf1vnkPbPPruEu5FTL6CyJ4paJ3Gr@vger.kernel.org
X-Gm-Message-State: AB4q+uHax865FMYmbR/Pcg6tZmr1nbMwJP+3TeFHy2/nlO5UscNfi2mg
	rn6F8j8d7HxqBntvuuLLd2KoylAq5cbBVoF5a8EQuIKmBMLvkxtt1NgG1640RKPNoMw=
X-Gm-Gg: AZFdTZcJ/oWgvlF6DrUMz5uyaoBsuAlGsb77i4Bk79ctEqM1L6lXUhXVGesn8VSD8U7
	kH4+6Sf+WkcGlQ7tWgisWiBnwX6l7CuHgBbNXhGf4heR8+JuyNHHjSPwYTug8FwbMVlvEnkf3ZG
	ws8O/ulJmA8BYeJbM2q0HH83NqIfjhq9Yeh5pn36yApaJyY64bEOhW3WZ+LMO136UNkPWCVTK7G
	fc8kpglULAjcCKehYYbJow7uXZeht4cxfQsAnfPpVCWhme7kq5Ml29B+tF9/OAOsf5HsrfT+fci
	zJv7+32JYvmboWRiQ5+UJhvCI1URsqUKP7gGAnLTVUF2ZmJNz3HlTXLnxgYMWMb1tZsi/d6hmWT
	loE/j84dB4ka8oOkYASmDlzp5MWwCzQauI2xvx9KAwrqXz/8GetX2x+cvi8857733uj6lR5uV42
	3Mvm7OjJSHeBj5k5Vz6vaRp7Sr4j/485FbIwlyc5q0nat4N6p1ZzOZO4edU11i3lTAoVuOsrMTp
	rK/uhpoBH9VuWctowRL8mSHD2ZzTrdLT4t0NS5SSAQ2gCOalQbygiNDqfnkprINUMWRX4LWJr/m
	6TsJAPrtyK4tvvUEh41kXwdati6ZTHr65W9PVsWJTW3TsgCLinmJy1jsIw==
X-Received: by 2002:a05:6830:6414:b0:865:c53f:2d28 with SMTP id 46e09a7af769-8661cc9f999mr3089480a34.27.1797454548173;
        Wed, 16 Dec 2026 12:55:48 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:47 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	andrea.porta@suse.com,
	alexander.stein@ew.tq-group.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] PCI: of: update endpoint ranges dynamically
Date: Wed, 16 Dec 2026 14:55:41 -0600
Message-ID: <20261216205544.2437831-1-elder@riscstar.com>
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

This series fixes a bug in PCI devicetree handling code that
affects PCI functions that implement a "pci-ep-bus" sub-node.

If a PCI endpoint function is represented in devicetree, and it
implements a PCI endpoint bus, its ranges property must be created
dynamically.  This is because the PCI function's BAR addresses are
assigned during PCI enumeration, and a static ranges property cannot
assume a particular static BAR address matches what was assigned.

The solution is to dynamically generate a ranges property for PCI
functions defined in devicetree that implement a PCI endpoint bus.
The updated property takes into account the BAR addresses assigned
during PCI enumeration.

Normally only PCI bridges are passed to of_pci_make_dev_node().
To apply to a PCI function, a quirk like this must be is recorded
in "drivers/pci/quirks.c":
  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_TOSHIBA, 0x0220, of_pci_make_dev_node);

This version of the series applies a generated ranges property for
PCI functions passed to of_pci_make_dev_node() *unconditionally*.
Previously, if a ranges property existed and had a non-empty value,
it would be left as-is.  However it would be an error for the ranges
property to not exist, and treating an "empty" ranges property this
way would differ from its normal interpretation.

In addition, this version addresses some issues pointed out by Sashiko.

					-Alex

Version 5 is available here:
  https://lore.kernel.org/all/20261209191511.2042230-1-elder@riscstar.com/

Between version 5 and version 6:
  - If a PCI function is passed to of_pci_make_dev_node(), and it aready
    has a devicetree node containing a "pci-ep-bus" sub-node, we previously
    only updated the ranges property if that property was "empty" (or was
    not found).  Now we replace the ranges property in such a node
    unconditionally.
  - The name assigned in of_pci_update_endpoint_node_ranges() to the
    ranges property is now allocated dynamically.  This is necessary
    because the name is blindly freed when the node eventually gets
    released in __of_prop_free().
  - Previously of_pci_update_endpoint_node_ranges() did not always free
    the property structure on error; it now does.
  - If allocating the "ranges" name fails, we free the property *value*
    in addition to the property structure.
  - of_pci_build_prop_ranges() no longer counts resources, it just allocates
    an array of the maximum number supported.
  - The value allocated in of_pci_prop_ranges() is now freed after passing
    it to of_changeset_add_prop_u32_array() (it was previously leaked).

Version 4 is available here:
  https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com/

Between version 4 and version 5:
- Updated the subject lines for both patches
- Reworded the second patch description.  It's still a bit long, but
  it's much more direct in explaining its purpose.
- Added Tested-by tag from Alexander Stein.
- Added Reviewed-by tag from Mani.
- Only one space (rather than two) follows a period in the source code
  and patch header.
  
Please refer to version 4 for more information about prior versions

Alex Elder (2):
  PCI: of: create a helper for building a ranges property
  PCI: of: update PCI function ranges dynamically

 drivers/pci/of.c          |  99 ++++++++++++++++++++++++++++---
 drivers/pci/of_property.c | 119 +++++++++++++++++++++++++-------------
 drivers/pci/pci.h         |   1 +
 3 files changed, 170 insertions(+), 49 deletions(-)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

