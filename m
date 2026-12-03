Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269012;
	b=isFLuLY+hKP92x3G7KJCt/wVkIUo5XiO+b9ytmjNtd6zP2+QdZsEwf+G5va0rm5fibS5
	 jNLE2Y6+hndQmkWeE3ONzHD8cOKnwszqsUS35VzzOG6yH1aiG6bOGekYlmrvkYQKoUvxi
	 G32ppdo0A7oFwZqUfAJJojuLE15QDyXEoINyZwSYtvHDGQ9cuGzpk2Te+fPV2qf3y/5up
	 QGtUWdXNSoZQkZApMVpgEijiV+ztBGfTavsMOK1bD6JLQfLTtXHu/LpDg6KCN0UO32upa
	 1Y8uAPnMQ0Ux4tVa69oKXWwv3qQ96E2CLdMkkfp3hgLVFinmrs672YTbpCXxS/rIdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
	b=RAn1iWXfn6Wt/dytOEhPXCwnwpuSK/+lmDq8SvPLpdefIWto+pQPQ+40Y8vstyN5sfzb
	 EI9JUZ6MO6So9/OljVDmdrFptvfiS0tMYFRkMT/z9EZjWVuXPrRKblWI5Z3hrinyox1dx
	 U5LN4x5aNOTMUz0iTz/dQhyTjXmAZn+dsjgooO8qeugIcVtI4vmI9gzU5QWAVTcWUUbAc
	 hirSdmk//2dNpRVi98IdNJUQvSNUpjVHG2KUdJqLZoeJd9Eyq1VPjs81pW4Vvc0pb9Lhj
	 nviHy4m040802P33+jt+0PM1kMbhMHXgnMYUqYiOggRJVg/RESjtiK3k7okew0ODElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHDl4eiF;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51E6606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHDl4eiF
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb684859cbso7952806a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269011; x=1796873811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=fHDl4eiF+92WBTZd8bSU9N4oqr7fO3i3dQZ0RiDXeWk9UfWXIG1oLYZS124a1WH8dj
         hU+zg3E1RxJ+DaPgju4u9/aDLJqtfbvJWoRYbB291kuEK6tAvgPDNIuzQphzpE9SGDWi
         Xu1KQc7jam8agHtBg4/oyzld8BwD2x4tegzy90YYXJjEzKGFFQ6VRcTOOnNsid4yt5Un
         +QF5O+sam/tjs9VCmdH1AqesPOY8lgMo9tw0NVBBbG3PE2zF+Uh21WE34kIKJd4UeEy1
         IOrmKBa72eOY2n1UkXreEs5/rdCkngp4IlUWCAMiZWk6/Ez8Jn5nAvJOULazerB4plfW
         ux5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269011; x=1796873811;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=Rz/zbvDegJzW9FzhHohnLTh3CD+b4hRicpvz45NCcAVVeGufd0R+BAFEVFGeP5niBz
         Boc4P3cz6ZeTVzddudkvT4VJDBoVJ2fILjjOz4x9JbUuk9ESGt0p2LVB2ZkEJav7rLkc
         jrlMuNVknMoIcMZzd0mmo9JCbKKMMF9+e6d4i5uk+uGBxKsh1jbmRKKYYSeIGU4rJIIF
         aifMuFecZXUl14ueXAwuVoanxPICF4k5V5WzO+aNYo9JSguC1x1vwERFE4Zozn3MAMay
         axCjcN5vxkuRWjDB3wrbx+rQQe3eQJXUbScdDZ5Y9usJlJmJ2dvyesWt9ZcDYO3aKeMr
         UF2A==
X-Forwarded-Encrypted: i=1; AL+hErFSwAedD56F/G718dqgq2VWx8LkTFRrM+VnBGbapiac485Sp/YWiEp/Mc8y6h9GlZ9Kox3nKJejI1R4@vger.kernel.org
X-Gm-Message-State: APuU4Z9I22eWFk+J7HNtW9MFIHHpKJz2r4Xs+bpoJeaoqiFjm7nSuiLR
	3YH/3Ar5gMI/r1RGZc+YQ+ifdccRBnzGazZL3hGrhg8B4WdfU3BBCAKr
X-Gm-Gg: AZFdTZceowtiTbBa6e47geIQu2JkQDvS5cvcLAyvsqVkoZTZCJHOLdXcwP2DLLRMXnY
	pKZ9bbQnrM9Xj2g/HI9r9/DY1+suxwZ0uAvQzPgXfrzz8S2ekG5x2yslK/yrwkMpYltxPJ7GHvo
	AW7CCEFQC1pFmI7ztmR3KnlhfDAPUODylRDFZkj++clvcCjowbfv7Uxp993/oW4cve8ThFG6jSe
	uHztA0aN2NM48j2MouvCsykFh3n9dJor8ySsQMJwlGQbmcYUzvaEmMhI7BNw1PIvNMCihnWRjqy
	yI6IX53W7u3gnJ1ntifCf+rJFGf1FMR9Dnw8hHNPw3vQMJWxVdd3wyb/g+SghAkijQAXACBRiwV
	fmTJjdkBRVlk6/HyCzxxDP48Hpco36R0E8IL7GQbLfWb2oBvIvTyZH/3rd+2UCldtIhZbFePGH0
	/k7rw2EoODwF/LGOwir0jleTt7oeQZjbwVBUmUcNkmJpz1pMa68xwvcvbFgikjNEw6WfhWZhp/2
	EF67k+3vF6Oyp1VJBFDdtaMFCVGC1YEP9mK3krRI3wFDJCtcTxwiTza4g648ZYcBVLfA/IzNQbS
	ylunD0mH9ZPGYww1q/cZMaFDSDNyrhK08BJFJSQgr0J5
X-Received: by 2002:a05:6a21:a8f:b0:3c3:6f6c:aa21 with SMTP id adf61e73a8af0-4014b65c64bmr42843166637.11.1796269010741;
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on boards
Date: Thu,  3 Dec 2026 11:36:18 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Change-ID: 20261122-fix-bpf3-eeprom-51ba6e0f110a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=4272; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=oVqx0l/uoa2GbTA3toQIpb3YQQn04OHar4yETbas96I=; b=dxhvcrfdNCKFRZWosGKu9+Q/rBI+/3hhtxHCvHBzwk8ql1Tu+n0VJl3ns8EYhgjSBa1fQ8dnp 6yBZ4e+K/QPDWDQ5PJjYhaeILO8Fhf6mNVkg2o3nLgXqf3YXKUCrS8L
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The EEPROM page sizes on several k1 boards do not match the populated
parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
use the Giantec GT24C02B with an 8-byte write page, but their device
tree nodes declare pagesize = <16>.

The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
corrupted write leaves both Ethernet ports without a MAC address, which
is how this was found. Problem logs in u-boot are as following:

```
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 18
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
CRC-32               0xFE   4 0xDC3129B4
Checksum is valid.
=> tlv_eeprom set 0x21 "k1-x_deb1"
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 29
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
Product Name         0x21   9 k1-x_deb1
CRC-32               0xFE   4 0x14813093
Checksum is valid.
=> tlv_eeprom write
Programming passed.
=> tlv_eeprom read
EEPROM data loaded from device to memory.
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 6
TLV Name             Code Len Value
==================== ==== === =====
CRC-32               0xFE   4 0xD4431C18
Checksum is valid.
```

After executing the `tlv_eeprom write` command to write data to
the EEPROM, a subsequent `tlv_eeprom read` operation which should
have retrieved "Product Name k1-x_deb1" along with other data.
But it failed to load anything because previous write was broken.
With pagesize = <8>, "tlv_eeprom write" through u-boot's i2c_eeprom
driver and the following readback succeed.

Tested on a Banana Pi BPI-F3. The BPI-CM6 page sizes were confirmed and
corrected by Junhui Liu. Correct the page size per board, one patch
per board dts, and the stable tree can pick the fixes independently.
So that's rather a quite big change, I didn't pick rb tags from
Aurelien Jarno Troy Mitchell and Anand Moon. If you don't any problems
with this version, maintainers, can you please add tags when committing.

---
Changes in v2:
- Split the fixes per board dts.
- Drop the BPI-CM6 IO change; only the CM6 core board's eeprom@50 is
  changed. The IO board's eeprom@54 stays 24c08 with pagesize = <16>.
- Add change to R2S board, since the EEPROM model was mentioned
  in a previous commit message.
- Link to v1: https://patch.msgid.link/20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com

To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Aurelien Jarno <aurelien@aurel32.net>
To: Vivian Wang <wangruikang@iscas.ac.cn>
To: Michael Opdenacker <michael.opdenacker@rootcommit.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
To: Chukun Pan <amadeus@jmu.edu.cn>
To: Anand Moon <linux.amoon@gmail.com>
To: Andre Heider <a.heider@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev

---
Zixian Zeng (4):
      riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size

 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts   | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts  | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261122-fix-bpf3-eeprom-51ba6e0f110a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

