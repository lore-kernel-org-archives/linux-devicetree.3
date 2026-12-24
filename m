Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119853;
	b=UIpUuUy/23pBaUZeabeUWd160QwHYjYpsf1UZ95pLBaISoms5c7JV/p8vAogrA4yzDZF
	 ZTECI78GLjh1R4qMYMhRuvuv3kdf7UpenQSl1QLhaTYj6j1GGkUrQm66eImJjcLV7ATtY
	 Ne3UJwJIO6wsT7MSRFOMpMCgefmQ9YsyTKKMpMiKghczJzsmRvI7/k2LisXLL71lkn2JH
	 OmG64YPFPlDwlHJEWwS8CaHe3H3pmut/dhKmODhS+rOQkzaR0ICrNlnAbEKZQykFrlDkg
	 jiNzlatAlS49bMp8hDQp0/bo+ATubWsfMJifd7zcob5x4hcCEG0jnYkv/Wzv3Tw0oCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=7dRy9qhqNTPY/SjSbZnJT5Q8H6fAbfBEUYKh2QLH/U8=;
	b=02KnyQxDtQpM+rmFQvre5cc8aRxucHIzUoANc2Qxr0vNJDeHKrWAXs0oQM3S0ugSaKl8
	 fmRc5PqNvecqxZD6tX6P4TwohB7i16QlAmn8VlgnYY7AZXZstOwU9Yu/Xoaqku7YJN50V
	 T2viKf8mpI8ZepJ8ZgiM7dYj/Rk1K1KyqbBD3h4nF7SzmkPApj1HFpOvAntAtH5Ti6eVW
	 DqxXgiRgfN4qeMXU3QcPG2GAl95PqTMxUZbGpWiCKedqvwmM8eu+RwLjggZUHU/wZhvZa
	 Nv0xlPvqo+zn5oSqmXn5TlcWQUmWKvypTi33+dW8+HzS0jNxwoKNBFsh+mCiCKZfkjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=piMSfYOQ;
	arc=none smtp.remote-ip=212.77.101.12
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF2E606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=piMSfYOQ
Received: (wp-smtpd smtp.wp.pl 17565 invoked from network); 24 Dec 2026 14:44:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798119844; bh=7dRy9qhqNTPY/SjSbZnJT5Q8H6fAbfBEUYKh2QLH/U8=;
          h=From:To:Cc:Subject;
          b=piMSfYOQeoAEfgHK/uUw/NiNsubHVaGPbnp0Ld+hEHprXXpaVgP3cqDo7i/u4DvtP
           /WR0IyWfn2E5s97iZQtTU3N4UoLLEX+rN4yzdIv/G/FRB6vQrIJaFtWr4eEtYn9UsD
           6O0GmQ7Ge113zkrgftgs32WhtT1hbTvaVD6RAaT6oewY3ezYBuXY+BVZBxZPsukuSs
           DDKDO3oqvq40pAcKJx2rVJDjJ+yJoTivPB52+MBOk3w+98vrOPaYmJlpqwCkhsQG5Q
           l72rFaasQWJNoPyBbDGKraMQC9S0aoW57ZWKxiGNRCNPliA/zoiKjfY9ezzl2hyWIY
           JhoIqhln+Bwxw==
Received: from D5441 (pub-142.188.multiplay.pl [178.219.142.188])
          (envelope-sender <adamszyma@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 24 Dec 2026 14:44:03 +0100
From: Adam Szyma <adamszyma@wp.pl>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: konrad.dybcio@oss.qualcomm.com,
	val@packett.cool,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add Dell Inspiron 14 Plus 5441
Date: Thu, 24 Dec 2026 14:43:52 +0100
Message-ID: <20261224134354.37472-1-adamszyma@wp.pl>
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
X-WP-MailID: 992867eb2afea4e0081de9508ae978cf
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000D [MbOE]                               

Add the Dell Inspiron 14 Plus 5441 (Snapdragon X Plus, X1P64100).

Tested by booting the DTB built from this series on Ubuntu's
7.2.0-18-qcom-x1e kernel (not on a mainline kernel):
- backlight control, including the brightness keys
- speakers, headphone jack and built-in microphones
- display and audio over DisplayPort on both USB Type-C ports
  (audio checked directly with ALSA)
- suspend and resume (lid)

The headset microphone was not tested. Audio also needs userspace
changes outside this series: an AudioReach topology under the new card
name (tested with a link to the ThinkPad T14s one) and an ALSA UCM
profile for this machine.

Changes in v3:
- add the missing dt-bindings compatible (new patch 1)
- delete the two non-existent speaker nodes, relabel the remaining ones
  and disable swr3 (Konrad)
- add the PWM backlight
- add DisplayPort audio DAI links
- fix the Makefile ordering and whitespace

v2: https://lore.kernel.org/r/20260508050828.7442-1-adamszyma@wp.pl

Adam Szyma (2):
  dt-bindings: arm: qcom: Add Dell Inspiron 14 Plus 5441
  arm64: dts: qcom: Add support for Dell Inspiron 14 Plus 5441

 .../devicetree/bindings/arm/qcom.yaml         |   6 +
 arch/arm64/boot/dts/qcom/Makefile             |   2 +
 .../x1p64100-dell-inspiron-14-plus-5441.dts   | 138 ++++++++++++++++++
 3 files changed, 146 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts

-- 
2.43.0

