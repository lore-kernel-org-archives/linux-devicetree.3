Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843716;
	b=PfAc3jOdiL7HJQf+SWQk4+CbLpjUhZ/SM1GQ4pGL42OlNL1QUpu19Pekh9x6TLB+rbdW
	 vCckaR+ndFDEgvstWSr5nJ6OTEpFskF1N7xQU7eXoOVNK6Jc2x/EnPI9PaJkosNfBZYyh
	 4TBm3arv/TLLXhdOBM9ypSdpIgzYLbg72g+Y//2VYAl6Orz+c6D/eHGYuVwGJ0/en6r3G
	 sSObA+Z/CufPabVFbOjH3TRxGKhH4dq05jJPAX4fyv7d+JCVA8Dz0etXTRO37dsLMw4cX
	 X4sTiWY1g82F34w7UecBS8EY7yWTSGGfLfF3raIhStcMEBD02WQ6Av1TiFZ5Z0ORZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
	b=dpkvTX+VCICAx3/uVmM0OhMs4rlUvywFjliyps4pIaEFyUso1zAezQ3HWJGunkcKU0MJ
	 bkCPFCNsyXF25hYfLDQr/sadTWjk75E0n8krG/Z4eHIIckRLyi10nbMbCQn2uoHHF5bcI
	 RhghnR57bln/LMaeII4h1tHrHuOFmv5zmny1wrSWXbA7WdoO2GrpT9rDMDOx4HPzui+u8
	 AHZeGCNqUJmuGhwqlv63YhW7nKDghEqgV5142jI1dFgG193U6Qid3usBnvZqEMjzHQNiQ
	 pB9kHd3MBJA9qHxLQN1cmNi+FoCxnkmFwiflFIq6bR379sfyoYUmb/HyB0Y22hzUy4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E710D606A329
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E710D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629c7cc36eso839465a34.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843715; x=1797448515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=2WKufn0+QRNDWwFWLkjPgVTLsS8FDc96jgm/cEBM2vOU45F8JwHTa9tr5MaX/q22Pn
         4OXU8wTlFbzq0SAYTajJZngDZFt/xL+vjKPDTM6LV+MBHbSJGJGonhLN3WqrYpq/YGH5
         /Y54/G9dz9hCSX10woAslrYIoSerbbEy9gXkIysCqQwsEc8dftwrFc8+sb6+ud8I8Ge1
         yiWfkamTKPG4zx05aMMthi9lSrxdiSn0N8502gLwcAxze1Eu3w0H87OamA4G8+PsPY3m
         8XHedojhQ3isBiSJOxe5++WvppdyXuoAno+FYvTG+IafqKOrLppxRRbaAlha2XJllGla
         P92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843715; x=1797448515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=F4CRb1VKKh6VmRwxLZxbLIpc3tJjrux5Quv2QXdsjer1YPBCmo3+cnBYcbJW1r/XK8
         zchIQMgPqDHZOGDnxumIfMLLfTnpH4qEgE1XK5Ipg4QGpmaxS2KrrC/cwCqypVx4kL+u
         5EveWOXNdtTrW9ljJ3broiklJk4hJ/grprS/VzmfP39yEuY/9QJKB/ZGZtKxfY8MfrYN
         exKxC6ik1Vngy29pQeWGhEg8tvIgtdNK+yUDRm8q6PNsGfZQQyTDp+/5JU3RQnEDaxHz
         N/nF1rWRyLe3EFNHO5gbYKcv58KUuyoSJGapTpa+OhMijvQ4fE+khDEmYRLV3Fp/kbfF
         NnsQ==
X-Forwarded-Encrypted: i=1; AL+hErFmDHvkMaP8zTGFcpOGqhSNa+1xDRSbWWdO625Tq8l2+KQplXB0SQU+Izg2AbhlQKNTnP0TOq3TYeR3@vger.kernel.org
X-Gm-Message-State: APuU4Z9jTWzs1J5n2Zm1FWmRAxMXyTd2TUWsv1d1NUot/ARoIX/dWQ8H
	7K4SjioewCYlKWBwvv9G9B/f2WgOWPWGgr2aDMjGyHjlDxa/6zFLHm6GuBZCmaPBZV0=
X-Gm-Gg: AZFdTZeHFNbtPo4vsWCZyNFtf98559MUAOpylgaWjD9xV+B9lwv+ljMj37pZXMXaRAr
	VqS8+wkciFE/5/3+nkCeW+aO1bIAgRpbmradpOxqT5MXMaPtJc/r1ZXJahMSXFNlPkWqDrI148W
	bztLiz/s0PdKkec6x2kSlfgkjx+KfHoOJNi55tuwCtUQd+OykwO6XN3ZRzoLIQEdA4Z0qTzftuH
	yFeJZE/Nzp/4tLbK/BKHInARxZVR1PH/84WfA4AyPUZEFxXHngqPtf4LKhf+JudkcRxMffQWEtv
	cB0lgnhbvWPOsruGJacNLYPv96L197VwX6x3yBFW7ErSUDNYbqtqLS7aWtUdGVpPjGFj7UUyBJJ
	mXK8057SYINpD6nbpWCDaJQSpJNerI2LHPpK+KyEhZ3JTrmIvbeOz07a0X9kmknsvlOUW6zKYkZ
	qY0ZVTnQlW3gvEtdhH3ll7l61rHPirFUQWdwaxuEGl5NtTRtm3rArq4Tfn3Dr85Lzk5Ib5jER4w
	IPoObhgsVxcRrdHllZE+jYYbDGa6wBHxOoMLDZviZf0d5Dzzx6FblQmX6UT7QTqCg6AdCMY8K0U
	gwll0Pzf1jpjKHICWBRvOJP0AEGpUE+HziEG
X-Received: by 2002:a05:6830:3e03:b0:861:57d6:b2d8 with SMTP id 46e09a7af769-8643c312fbamr2977278a34.15.1796843714574;
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
Date: Wed,  9 Dec 2026 13:15:03 -0600
Message-ID: <20261209191511.2042230-1-elder@riscstar.com>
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

This series fixes a bug in PCI devicetree handling code.

If a PCI endpoint function is represented in devicetree, and it
implements a PCI endpoint bus, its ranges property must be created
dynamically.  This is because the PCI function's BAR addresses are
assigned during PCI enumeration, and a static ranges property cannot
assume a particular static BAR address matches what was assigned.

The solution is to dynamically generate a ranges property for PCI
functions defined in devicetree that implement a PCI endpoint bus.

					-Alex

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
  
Version 3 is available here:
  https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/

Between version 3 and version 4:
- Dramatically simplified the description in this cover letter.  See
  earlier versions for a more lengthy explanation.
- Dropped the first patch, which allowed a null pointer for the flags
  argument to of_pci_get_addr_flags().  This wasn't really necessary
  and didn't really add value.
- Indicated clearly that Andrea della Porta has tested this series on
  the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
  The current statically-defined ranges property works for this system,
  and when the necessary PCI quirk is enabled, the dynamically generated
  ranges property works correctly as well.

Between version 2 and version 3:
- The ranges property for a PCI endpoint with an existing devicetree node
  is only updated if its ranges property has an empty value (i.e., it is
  "ranges;", or is not defined)

Version 2 is available here:
  https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/

Between version 1 and version 2:
- Included the first patch (which was previously posted in a different
  series)
- Modified the last patch so the ranges property is updated only for
  PCI endpoints having at least one "pci-ep-bus" node
- Rebased on v7.3-rc2 (and the prerequisite series)

Version 1 is available here:
  https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/

Alex Elder (2):
  PCI: of: create a helper for building a ranges property
  PCI: of: update PCI function ranges dynamically

 drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
 drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
 drivers/pci/pci.h         |   1 +
 3 files changed, 173 insertions(+), 51 deletions(-)


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

