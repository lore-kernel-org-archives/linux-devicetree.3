Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669500;
	b=EPt9We5U4dVcHyI/R00uQrZyYBZmZvgdNKsY1of4R8/1arKcQlP8ELkSkwAaDCmMqULP
	 y3FTP1FryXD9BSWu7+jwdqFqZLX0HIaj+wWdHi01f0jGheRXEMcmsVKY3D8p4VF9i+PRs
	 88eS3D0g+4vkdmFcB7exwLE+MzMvY11lDiKXghHSPTqFrTQjkP1NN951AYatf/XgQvi4P
	 q5dDB2TVBVD8yDMCRa6v4JJ9/MiBai1Sqosat3x9e4dAaE8flT3tWEaUzr4WIr9OCgwwS
	 WqRHyQFzIP3ypmke3qPjqxm2qpxaJ0lfRJxYx3MAmUAStBCsQAjFcfaK4SSO5VTQOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+yE8LMjRGFnGzAgzQFqafaInfiusqOsBomgvOjbSemE=;
	b=GlEqXCsBcyJUKpBI1cAhVXyLPz8YykcfVpn77WFdbO5mGRjdYWO7aPSucPW4nXzjLpqg
	 5dle0559d+cl2SCSWQXVeajB9KLmrNoEnFViXNkJDoqdkybhTkY9k/wp4zjSQdyEJXInW
	 emfL2DNaAtueMHy2RyoRi0TuSDfWCI18BNJSQe7xs2Hb6l9i6D5V6xJH5BGPqu++h7K/5
	 u28626cQfJeUYJXNwPYirRuD7wOa45toTvaa6cJEpkaZQWdEv1ZRvGLfNht2M2Ibv+0xZ
	 KbvXsPBE+b9o23tIREoEYHW4LWQ/9ioYveWzX9JDJmeno6XHRRCRx/fenGWWCzdb31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OuJAo7y5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E21606A31F;
	Wed, 30 Dec 2026 22:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OuJAo7y5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuK773100357;
	Wed, 30 Dec 2026 22:24:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=+yE8LMjRGFnGzAgzQFqafaInfiusqOsBomg
	vOjbSemE=; b=OuJAo7y5IYyvJ6BhX6ywAvif+1SgtE4oNCGtPwQVpo82dbI4J3Q
	Eh2iMmG1BysFXBKuESiscj0EIq6bF8k/T0nvCfHNVHY5yzKZjL/uvHw5mAEc28Sy
	76qNBu8P0FZFVHk01lefIyJwFbJA4wCjSkx4WdcvmTyVxHC0fMTkogBkAhig9GsL
	BSb3TH4DpXiDKx7kbwbmk63VDwRhDCznmNCa8HMDn4fVIElMnPRehikAoXtrM7zs
	MqNPD7C95ENg2MFUD4ZnCgQ0IJKKrWPDfFYFhinvs1/PRqVxnpT/PBbWahOgsgHl
	RSSfHSh9YJhuBYvglXwvNZzbWavo/J2Qmfg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa431j3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:56 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUMOrEe1204352;
	Wed, 30 Dec 2026 22:24:53 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BUMOrmM1204328
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:53 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 29749658; Thu, 31 Dec 2026 03:54:53 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH v3 0/4] arm64: dts: qcom: add audio support for Hawi and Maili
Date: Thu, 31 Dec 2026 03:54:46 +0530
Message-Id: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA4NyBTYWx0ZWRfX7HJjlN4IoJY+
 oO1t00jJ0lYKbozHMPeEpm27HGkIkrZrmZTFLZhvEHD3W1yQv5HUcYT5i3jMr9Mw1TgtwaMiZBp
 4hZMnEnQIf+1N/iFCKFjdLg5GcZLAXJxN2C5uwzK99qf0Z6xnhWclEpZqoN+B8xLnYCf7C2jAsF
 lLqo+9IAYykqAEnkGUMn3QSGjpalDvSotpe6pCDBueFPNcva+ujBJ6j/l2irLly975yPOPhx3Qr
 UKs/yhWSgPs2h7eZn4j5GD5yx1f9QiBl40wR73Bjv4e5qV8Gc+36Oz5pmxZxPKxyc56p+sKPYOx
 nNQuv7bgsG9tLm3BUx0c3K0uMItZhrXgNRH0B7p02qmc0s+9LsjvsIDt+H8UaswguUvws1OGGnM
 jnI+Cb2oM8d7YbgLnf4zxxAqz0ceP6nJgW8WVtp2/onlr8U+LkV/GDniQcg/Y4VvOwhhGqNI4S5
 yWitAtr43M76n597/RA==
X-Proofpoint-ORIG-GUID: oJAA13GFpBzrC9EuJjKii-fG6jMaqLgo
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3584b8 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=lArhWu4-aZR_V23EwyQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA4NyBTYWx0ZWRfX77UFIHAFitk+
 lhWGDRJNcG/d8fr3clyNhbnBVyMEfLbhzt2bXmv6jDqzO/Ol7IyE441Jwk3EwOhulSCuFsZPiTR
 XQmJSII7s/udlsz+o50svgo5X2pxT0w=
X-Proofpoint-GUID: oJAA13GFpBzrC9EuJjKii-fG6jMaqLgo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300087

Add LPASS audio subsystem nodes for Hawi and Maili and enable playback
and capture on the MTP boards.

The series wires up the ADSP GPR audio services, LPASS RX/TX/VA macro
codecs, SoundWire controllers, VA CSR clock provider, LPI TLMM pin
states, WCD9395 codec and WSA8855 speaker amplifier.

Changes in v3:
  - Addressed Sashiko review comments.
  - Routed TX SoundWire wake IRQs through PDC.
  - Renamed LPASS VA CSR nodes to clock-controller@7ee0000.
  - Sorted LPASS nodes by unit address.
  - Link to v2: https://lore.kernel.org/all/20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com/

Changes in v2:
  - Rebased as four DTS patches after the dependency patches landed.
  - Addressed v1 review comments around node ordering, blank lines,
    TLMM GPIO ordering and redundant speaker status.
  - Folded DTS line wrapping cleanup to keep checkpatch --strict clean.
  - Added Reviewed-by and Tested-by tags on the Hawi LPASS patch.
  - Link to v1: https://lore.kernel.org/r/20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com

Prasad Kumpatla (4):
  arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
  arm64: dts: qcom: hawi-mtp: enable audio playback and capture
  arm64: dts: qcom: maili: add LPASS audio subsystem nodes
  arm64: dts: qcom: maili-mtp: enable audio playback and capture

 arch/arm64/boot/dts/qcom/hawi-mtp.dts  | 205 ++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi     | 312 +++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 205 ++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    | 312 +++++++++++++++++++++++++
 4 files changed, 1034 insertions(+)

-- 
2.34.1

