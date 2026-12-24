Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139047;
	b=qA32aV/7aYWr4fVqlXbN/v6DvrUWFvfG3YzhlUjFTMfd7rJTFLwoOAbJ10PXmjfK81qL
	 5ilWulZBNiQXa4pJtEDlzBmmMecQfqOq5FMskvuQjs62kDR0pFIiOSW/pXAZNRYeabCCj
	 tBWMuSd0HbUdBZiG+wqCQUHNZpSdHYv2LpaZ13Qwl/z2rhY4ygWQKes/9DoFxz04y5TP/
	 xzrv2Mh0Ce9+v7BkHV+kVtqV5FWI0Hl5pNfEWExvBiCNQvjRwyriDkorLJMpe0BiIc4G/
	 KP3NbJTuCUV96gThbzFR+wvGTxA8sNIJF1dQK87WXN6L89gBZGuh+E2Ocq6gzmwL0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
	b=CzSkWJh0RdgLofbROXdJfRTxEPjy2XyCduPQXt8SJU/8GR3haEf8A/FPgLzuO/1wHZws
	 3yK5MqNu77O+P8W2HLbyaLwQGVX1UxvlT+1HNVCv46D6wCCRa4mpk5cVNohI+lQX/erQ1
	 IdCFONZ8UsNseRcOTAIOx/tef10ZmZ4Ni4EzVN/5k8kkodccy1LaHpbJeO/I0qA5m8sT6
	 JskIgW9ue1Ln/eXYdxvwhZlQzo/knM5iTkbAP57eEK3KwZHICDsKkYf/nKI6PJEsQJOLs
	 0nZG8TFMVtXafbAn5bEMVc20UaN1HJ3t7jJx9Eit0h0/sD/To2fyFMeUtcC9KCinEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F92606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 19:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4024974eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139046; x=1798743846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=suab0PpMF0yhnfLUelnTjWqdokV++nb3yRvLz1HFU1JbGtlJ0IeBh8rtd34AwzgebB
         rgdy2DzC+D2bS31NdrEc7vn9PKnmDS4kBTu0Jw0KKzZs0dMz7KDCgRE377BV77oFaqIh
         A/RsgSWCHP9F1veSzWBLZUidVe1AxEr34atR8ZI9VI3FI8Sb8l/YZcYV0fIkfVNxjvRv
         XOfuSD+5aoLR7RQq/VGP+0QAybk1FbBwtxK5Qr+mcYGx0a0d5Q4qOwFmzMSC1iPohPNN
         wqsit1iMavC/wjqOL36GJfeI6qAaWLPrM4pk765D3qaGKiWUajQSHPF7e+Ktw+nt2A4V
         tZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139046; x=1798743846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=HxQbLh+rEtbVIiVmEjsS3BrQLCFty7dVQXcZCprplGnM4XQxIUuN91PxPaOfHh8uB4
         sgvit456dR0T6G6+4LbRqSxZ51XRaHIaMjfnkzD+PY+8gWB0wuIulplZrp3LzHW+oBOF
         8KtR2Em9Xn7wK0oHtVbVV8mR7PvXlQVU2vVrCr8B3puDLcfQ2MR6CrLttDt64B92G/S1
         qL+pVkL1jFfTCZlAEcB+wDTiTG5cmbHJOi2g7pWVCnzS4r428D72cN7DcoRA6Ggat+A3
         qI+5sIcsjheNMsP/th1YVWB2Qb4b7D6WaVkLAht93V/nCbmBz0qMDkJbOoZGQHWy9LpT
         F/5A==
X-Forwarded-Encrypted: i=1; AL+hErGIpOEveWtBRbmO4Hq2jKVju5NG8V6TtuXX0dFwe/BnEqTbrfSwwCPKtQ3wnBVIVUUfNW6TXw+zam2E@vger.kernel.org
X-Gm-Message-State: AB4q+uGHjgLC1fx5OtkWrXHnTXJf75iyvtuIFO0uQZbxhiSBTWFObfyJ
	CZFM6oGcrZZkWlDg4aOIJ5dc56MJFUnpq2fNMMWUi5KAS9hsQ5sLPx6u
X-Gm-Gg: AZFdTZc5lciFsTnHZkZruCGti5v03sBU+TWs2pWsjUYLxsjg74LLAyVuroXubi1Q6uT
	+tRbssWl8YgRFSdZWa6RpLuMfJ3+k3oN3sgU/w7Z5m4Hl+75nIZGFoIdagd0CacqBqn11hnEqR6
	VekbMAqSkcvD3Av0wbb5xuLs5kyledyBnXjnkpza8uTXvKjggc5DEdf+TRjdLUNOVLFOjqIInCk
	JDyoT4mc8kulvXA14arS5dLK+rVGRYPfbFly7/d14gB5ejVeVAW4xCl3G35BZs+lH2Of/HOuHYZ
	qH+7bf0zG3REVLm8hgI+D+h6bOVfmPeYbrfxhoOGQ2gT36a/DAMsgVw3pF5zcJLhCDhVegiXcb0
	SJHttgHyrMQJR7IxyYJcJlNmg3oLWRmB7Y/+eUJdpS63l3PMRNMytjZDKn6VHFDHqtTrpwXbYen
	VLZYSssdjxW5xQvmqaCxkBhCSPAuDGHmk5Mvo3g04D3xMkxfcG0leLy7BXnf0wArz7KAS/DZ+4M
	5k+NcZT4wtwebk4XTU5m0fg2q1dkFRChrhWMrN2R/41PvbDp3sP6LaRi3ucPGFu+KWNAPbMlnJF
	z2lvQtEsQ4bgS0SKkeZtbXtHtQ5A5cqMKiVFF/EfjQfUXImcQA3iWXlEU9Mpycmd98IRlP93
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr14367390eec.17.1798139046114;
        Thu, 24 Dec 2026 11:04:06 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:05 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:34 +0000
Message-ID: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

This series adds minimal Device Tree support for the OnePlus Nord CE 5G
(ebba / EB2101), based on the Qualcomm Snapdragon 750G (SM7225) SoC.

Working in this initial submission:
- RPMH regulators (PM6350 and PM6150L)
- UFS storage controller and PHY
- USB Type-C / DWC3 controller and PHYs (PM7250B)
- PMK8350 RTC and PM6350 volume-down key
- WCN3990 Wi-Fi (ath10k_snoc) and modem remoteproc (rmtfs 0x280000)

Intentionally omitted for future patches:
- Display panel (s6e3fc3 AMOLED command-mode driver not yet upstream)
- Battery charger and fuel gauge nodes (not yet in pm7250b.dtsi)

Testing note:
Hardware-tested on a OnePlus Nord CE 5G EB2101 (OxygenOS 13 F.64 firmware)
booting Linux 7.4.0 (569b416e5). For local boot-testing only, ABL
match IDs (qcom,msm-id, qcom,board-id, oplus,dtsi_no) and a
simple-framebuffer node were appended outside this patch series.

Tool-assisted-content disclosure (per generated-content.rst):
Drafted, audited, and validated with assistance from an AI coding
assistant across an interactive bring-up session. I have reviewed the
final patches and tested them on real hardware.

Bhushan B (2):
  dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
  arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/sm7225-oneplus-ebba.dts     | 312 ++++++++++++++++++
 3 files changed, 314 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts

-- 
2.53.0

