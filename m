Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885805;
	b=UPercJcPe4Wf8oc+WfvlABt0gb1kJLXH2GbYU3dXASKOPgvXC3Ldx7tINi1nKxQOvRSu
	 ssD2iSFs5fykf8rJKJQdJ0w8v97SuZf1jgcDnTXhyrUK0VYe9ttgms+1JzFCvg5cTBBVE
	 10gNciG+BOU/JsmxXWSf3fCMhb6q/Irgx+RnIMCGpZbck3M4/rQm67BA+sRgU6/0UsSGn
	 QnuWef4CV6rHZJ6Cg0o/bzSJMl/52WouC0bErHnwo4V7PcG0efHS06LPSAjtmoYH5eGI5
	 39iVebT662Z3KCyVXmwbQjbOl6RKsnttJyCDylYkxWdOU1S46tM9Ng8lCXCfjU9PXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
	b=wI9UKiwFrvtAtOC2Z9GRQvBQRwWbAm2ZExjmfghMSwxagtPRBEm4xBOdS6/u5olfJUSz
	 iqW1CAG830MZO5itVW8SwQV3MAYDTtSUiELuCHiLTxhTLvDXinKLhRQSzIlVePZc+judj
	 SJMpA7ujuWYbFwvMilCYfuSOMqIt92OYFCtqHJYAYx8VtzArfiWYANWFUqzH1mggvAvKC
	 a4CE4nPGSoryIZbtl9P1VbK8iOZtXTJKpSbvry39JbBfD+GvSSIgzR9p6UHJ26/+p1/CJ
	 OsfmsFosbavgauLfSQYjoWfzTPzIXcA9bISlI4yue1vUAeXV7uHKfT1I2puEXXjYm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C8F606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so275343b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885804; x=1797490604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=Pdb49RzvYdBF1x3Md71H/H9SFbpYrMYlNDn3AEfGcF4nixTUh/82dnXVVFu3W9HZRi
         ejV3YfRgWEeKLhlbIlBELgSH+LE6MffSRYmJTvySbAtElAid/1B6V6D3VzPx/t700Gyf
         LWWFN/ZlvSoM39oW6lunUg2gBwOmI+I66ZSCYsIgEUXIM/DCNwayfO4NhIb0U8PZSj3D
         2RjerEsgRVFM1qC2GOUGqTVB+YSzTSAT66czFH5MSPKrgM/ue4PKVmfEo5irprv/8zXP
         W6ofSBhEXTkzt5gGcuVvCbfHFMOyfT0DF6oAzZadCrwNkb8eMAJGrJKU0/+TerxqtSSv
         sc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885804; x=1797490604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=1Uenx+Fw3NI9CgL2QvQ3fHr8G08SPxRxtjtskmtxvNVHBMQiuDX0p5A61eX52mvXso
         gH0Guv/TVuXX2Q7KiOJyIFqvnYVAwUtOKvoI3+64Ihrv29nylQVRKHrxV6rg3AnBjFgd
         by0RLnQuwQxTUfKdM0rs76otq64wlO1iH7tF5F0abc5cZV9PKeOp/sjRLtSS9aSpTcjU
         zisRdHWnMPK8Y7Ya3bVU7BmyWeJ9d6fBh5Yox3AH0IZ4v56+WrXt8WSvBbRAkdVav/cm
         48bSTF0mp38b1rCFiKUb1oS3FOPqWJdf5llfXO304a7vpE1wAl7g4IFL+BJc7rKOwi6e
         6X1Q==
X-Forwarded-Encrypted: i=1; AL+hErG3uKolthIwGDNFQekW3vtnUZkMvf+++UxicZzLUe66nDjtiFtJ5cT1TJzzvWuBP0nbfgCdadgvZI03@vger.kernel.org
X-Gm-Message-State: AB4q+uEZtA7fpERLib81X/t7YTKfVWKWnntbeISPhBt4Q28F39E6Ytxl
	spgq10lzo3/1njgUp92apMxjgSQNIjWo6iUtKQRqZh8B3qjVhoMmNuTq
X-Gm-Gg: AZFdTZeMdGM/MIN97/+c6hgbK3I7qOXoPEIDhEDYsxj7bC9N5X17t1iFWbj1Ah1VEUc
	iA6WJU74e3u3d8tFTOZb8gk9vz1VEyHYpm6ogP53ShbOwJ83+zF2qfbV0gt1T+5RAyV8kSLa0nE
	yb1QgQx7p2Xa/QunTYfVklc5Zc0kX0Ce4/XqwLaKNHjt8Suwuk7ngN/xesORIRiXECpUuTDoBYi
	MQK7ja1Ly67ce4bWNvpYaJlj7OprkkA3jbo1aeSXOQFXx9zwNNTdJJhSQLtzYVhEhRa6AoToRcq
	GdAIYDyckfM3in4TaxivOpUBQ5WE3AmcuA0j8HaC4ecAIGF5eskv4iNE+OT/TeJLYS92kluLLss
	KZR87s1NGgmm12M+glR/2fF+DW1y4lNw9Cjx0Eq2E8xXYJUGaUeiJNdLu59epL4bHwXdKd5N3JX
	Qgqj0wHtlEiMw61fGB/8k94mtZmBK5eL4GgK3AGzxU/kjixPkKvPHO+CohabYju8h8ydE6ylQIa
	gOiOnqzu5UJLwr8d+3uLSD2D0EDm+oeQsNpsf18FAY6LWa+ly5J3qxFnYqmfyWBHXVt9BtpM6VH
	TL4dBgk2oEI3YBO1SMrsnCETRJTWQmItkrXJjuyTFSIqjutN0g8WUFMBlsU=
X-Received: by 2002:a17:90b:2f50:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b86f518107mr5512828a91.62.1796885804016;
        Wed, 09 Dec 2026 22:56:44 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:56:43 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:11 +0800
Message-Id: <20261210065513.429109-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The DW AXI DMAC 2.03a IP carries CHx_CFG SRC/DST_OSR_LMT fields that
the 1.01a register map lacks. Add a snps,axi-dma-2.03a compatible and
use it to raise the memcpy outstanding request limit from one to eight,
the measured optimum on the X5 DSP DMA:

  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v4:
- Drop the DT property approach (v1-v2) and the enum approach (v3) per
  Frank and Conor's review. Introduce an explicit 2.03a compatible so
  the presence of the OSR_LMT fields is expressed by the IP version
  rather than a tunable or a probe.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests

 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml   |  1 +
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c      | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h               |  8 ++++++++
 3 files changed, 22 insertions(+)

-- 
2.34.1

