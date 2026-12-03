Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317019;
	b=zEb5MdnKqlh0jKiAzSSLrOzKHf8p6YwQGLz3+eC2SzcnGMGsz9KLHn/yRdsZxf6r7lwv
	 KFPY4/uwWpiWrLcCPoZaZDaRjhMPw/Cn/62HPs5LKj5ep7sS51oE42EhfnZhs5CesybrG
	 L6mEK8GsPEFeQsK3QSgq4CnReJRgrg3C2GQHC5goH+WA26k9c4iztLSb3SOab0ro2aBcD
	 9xxhUPnm8ZBC02zPq96UK3XbO285ppkizs44qenAi5APgm0hKDekplRQlwFQcYRNFeepR
	 Okh+EWL0EAHKowj9l/uzNAEUe4RWkzOCFjf+vY7+FVk5PBSUHlWYsHeMT8jAAnSWCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
	b=uz3RTfLQKoFrPoxd/aYuYFOGmkek22VNU3uRQM6x+6S0/6i81NpUWqJy9UGpwu3TvnEA
	 Bp3I+0IXqjlsWYsOensoDzYEK/NI1DaaW+EQa79WECbgPZQuEXfipIA2tlsNwK5q0ufR5
	 79278lfPOTnfWEFgrpeMh0Vqfpsx0ZSezgQeYvZKxhhu5aKIdrtJ4gVDJfMM9Us6xtpiI
	 tRdqmdY9iWMaP3XXanI7DZ2piFtJNOP0xqujE8XFIOvb2GSfv0I94i67vS/J9lUZ/9euH
	 YpYO+aDGcEwPtBvtAglknFp+PWopVts4Yfv/beVI/5kmqelJjSB4sufESY1iSazfPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51126606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51126606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso137020445e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317016; x=1796921816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=G8wh5Rdy13Y5USvnBohQlkWWLEFGBjQ/9tcbitErUVcomDz4T7sj2P4NqSMWdxMt6W
         mY33jm9L6rvRjiHunla2U3Y4jJ0dH1K9/fTWOpvwMam5qN91BuLBns4g1//3Fj+QDxvu
         ltoeJMptRk9/koUtOQaQ+slZq27ohgCVr9M3TTmEv4G6n00IFoc9+0oiD3C1YgpB344r
         tddoSTBNCg9RgYEg8GphT2srL6UBiMIFLc+dtuTCFrCFEb8x6NjYmB1r8AP+3nvIhz4u
         Jtd7O9I8Q/3wb50UNODWRJmqLE55yIePMw2SXzmBNT5m1iQ/yuCVDnsWvgHJUSPbPvJ1
         az9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317016; x=1796921816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=xfIktdGaXspV0bHiO59d0AQBhiXpfDKRSv82joUHyyhL2fqYn2niRXBNCpCuOfNGPs
         h9/mFXFdbA8V4diGcYPfz7WX4Ck3QmOGDVtwddIKpBDIuw0q8OZ8NY/JJaO4r8jsNcqB
         gyMHL4bv8fOKcduAnJeu/4kDrpCY3//C/41K3hBdyZNOSAuA+nKc8hBr0DnZQPgRgtU2
         3etNCGKZ5hI4nwzgmzNx2j6Uh4qMhTa28mFN4VgER8Si15FgDEulpK2K6wBT6s/eksi/
         N8v1CxkZ3x/DuNYjmzh9n2k6HH8mP2CY14rhRzDYwN1+CZo4tu47zpHzux7eQJbOEHyB
         JguA==
X-Forwarded-Encrypted: i=1; AL+hErHe8fNb8raxwFqxirZeLCLElapdVS3waCAgViO6bw7FJWCwkgsMPdrPC2sZwFj5FDn9IEGXNwEhpYx4@vger.kernel.org
X-Gm-Message-State: APuU4Z/WMvlt9D5LoPTvNIsm/3wimNEBJs0R3bHCVNmDk7dQ8d0tG8ZX
	PjO9WWAdfFzsAX3vpB5f0oC7X92/+8faAGPoqGvhnqhxwjc/lgL7O0WS/jsvs8AVvLo=
X-Gm-Gg: AZFdTZdVn41O/YOHGIwSnvnCqxQUG5fNq5z0ERTkRatr+tdqYL1918vNCPUQ9arECk+
	sAbo9gtbgg/YqW6VGCx+C7P4jdafGTOH0WH7xB+yfZNHnFUUvy7DWRvkakuqNuHioRdcLsC+29M
	C1vNSCcGRGXMow3sNT4Ltbs49pRkUP97O7lsNku/Fsy2hYxB1BH3D7kiWGCXLb1CYxNOudyP3Pj
	0EgKKOl0M/4tsUws0rIYI4JcUiPD+abhHnKN1txxAcATnVKXgmIDZDOk3iSqdKXhKH41Yq5umjt
	AMgHNv8hGRJAweuJqHf25PXbdLKjIDos9HtEzpVLKyYwS/asmjpkzwZF8kSj0THNvRlx+CyO0y2
	rbmapHj6HYvW+xQyoTnKFf3fKg6ZLCiNUjca9savobbMAr/DYofG2Ys+3IYkAPIijIki9BWc/QG
	eIihJax0aP/01CjKDk367vMWirMSqxJ5ZRSk3jDgFWhJHAtyQNk8SisgOlWBSgnzV6HFldxjIVl
	4DCfpgLc2mN+SGV9c01qaF4jAmEFAF3plZwkSjOJaEbqt7VMVomGq2Gl2/uuzqNC5Cm9Hr+9P8R
	UTHl70+JNhggom1YXjk4SNuRJ12nMqeOgbeIGRUsqppnaUWqKHTyEZg0c0JkBJ76JtNob8oMFuV
	PAul6omnLyB4=
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr911678225e9.3.1796317016398;
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] iio: magnetometer: mmc5633: Binding, supply and mount matrix
Date: Thu,  3 Dec 2026 17:56:50 +0100
Message-ID: <20261203165654.54866-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

The MMC5603 and MMC5633 are listed in trivial-devices.yaml, but boards
need to describe their supply and orientation. Patch 1 gives them a
binding of their own. These bindings are also used by PebbleOS, which
is where the need came from.

Patches 2 to 4 add the matching support to the driver. I have no board
running Linux with these sensors, so they are only compile tested (W=1);
feel free to take only patch 1 if you prefer.

Changes in v6:
- Read the mount matrix before enabling the supply, to fail early on a
  bad one (Andy, Jonathan)
- Add Krzysztof's Reviewed-by to patch 1

Changes in v5:
- List the datasheets under the section in the tSR comment, and give
  tOp the same full reference instead of pointing at tSR's (Andy)
- Add Andy's Reviewed-by to patches 2 and 4

Changes in v4:
- Describe tSR and tOp where they are defined, citing both datasheets
  by revision, page and section, and drop the older tSR comment at its
  use (Andy)

Changes in v3:
- Reference the datasheet timings tOp and tSR in comments, with the
  tSR one in a new patch 2 (Jonathan)

Changes in v2:
- Cover the MMC5633 too, including its I3C connection (Jonathan)
- Add supply and mount matrix support to the driver (Jonathan)
- Drop the mention of the missing I/O supply (Jonathan)

v5: https://lore.kernel.org/all/20261124094632.8879-1-gerard@teslabs.com/
v4: https://lore.kernel.org/all/20261123202616.17334-1-gerard@teslabs.com/
v3: https://lore.kernel.org/all/20261123194943.57601-1-gerard@teslabs.com/
v2: https://lore.kernel.org/all/20261122190836.66111-1-gerard@teslabs.com/
v1: https://lore.kernel.org/all/20261122093412.71604-1-gerard@teslabs.com/

Gerard Marull-Paretas (4):
  dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
  iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET
    wait
  iio: magnetometer: mmc5633: Enable the VDD supply
  iio: magnetometer: mmc5633: Add mount matrix support

 .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 drivers/iio/magnetometer/mmc5633.c            | 44 +++++++++++--
 3 files changed, 101 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml


base-commit: c44104f3642da720164042623e4832836aefdd8e
-- 
2.45.2

