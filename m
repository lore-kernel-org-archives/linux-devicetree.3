Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336546;
	b=IOvD+sIsFt51LH77pmbTiP1+MquzHBsV/sbcPBryFPs5AXd8WnlHMfCyMxk8+qpv64Ly
	 iR3hml2WUECDWKyWjgLhZ3rf8O5Aqru9+p0a4qe7A/oIY/ERDdaQ9O5gz8UDL0/1Jn96X
	 5eStG4H+rcVsdAcnt9EwJOvf1yO95XWf8Edr/+O+RqGZ65ho5JIhUnXXBkpJ9lmo18FB3
	 ZgvjYP0A0acFoCuCwLjErSGJAj9zDbWFhWRDBpy81x0qQw5GqKdkguIN6pSvLTlz4mof8
	 B/gkO4rI6KtBNBTX2p8Nfmq/JdGWLWaM//ctoU4XkP8FdYQ6HDO5YO0LPKq5pLINQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
	b=LFAm9hTnQZY3ZhC466a7IFD/lf1GzXyaEqM+m/HPU0TZ5yfrsLcgf3fEtdOrf2w6kUev
	 ZfbuyTl929Ma8BHs736veJSXsnz8xN3SKQixXq4ebRNIVE4UeLartFLQ5FyycBgP9zbMZ
	 4rz0oEeQk7sVaBbSHiOxe9MWU7IWo0hZYThPTTK3WpDZH5fybT8L1oLL/eM6wXMfVOtJE
	 iOwIZ7OEb5z8HHoqCyIcEPachN1+QjulAZoWScgziTUsPIpTYUOygOGTdwkjAz1x+yLg8
	 72Tap++6uqybxysdXeLzlI0Zv+H5X79tOo31p81RxAEmcF4uHYoZTJx5krJiDLeOEYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIQUM8i9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78592606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78592606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIQUM8i9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U1p92433713
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r7/0nz2ZrG4ZwkP3I0S4cL
	YVnFCY5mSjeFFX/vh+Azg=; b=RvhRjeI01dpXIliwNGbm2x2+IPCfMFT23elE6N
	57Gt0i8NXr/4Iejar9qOoiTpTmpXAqxYJH80JrawRS58Y4mAkyIImNwtTmphLuU8
	Jft1DUUqYzztwL+jjncLQ2ePq5hm0p3IiYctKFo5jq+E0tZb73yjjLKbQ2ibO/2U
	uCZRaeDZDNDHZ/HbWtV38KeBK8Zu4Amal0gscehInfuozc97akyOVi9+ZJlzbqdC
	RyMDk+Fcs6sOHFzHsiE57hVswypa3foZiLLc5D+gyYErDJQO2zfLd1JxSvz1r8Id
	hUZK4ojaQd8djJPVRGFnXXiDuiWW3AXGzjRNetGC3EJThTfA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e18s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so692854a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336543; x=1797941343; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=SIQUM8i9vc8whydF9CBXj0Cqj05HdHuOUB4cfeBfD+ZgSeejGIqR3TaypPV4CRLJVZ
         KKUMt7DhBzZk4u2B4XCeW7tcGNTCpNi+AdjdknyDH/2PbcRr3rWy5o1gFM69oPoeZcBq
         hWk+srIOMyKjJ28FHY6z7BYPElJtfpfOSrFBFggu6gjN1e45HF14vWjMhiYNCwlnv0LH
         VUgXcXZzJNpqgJnJ9P9g4K0hCEgDZLYuI8RDr5oRPHuKnPV0eoUubP0G1AbABroKPPT7
         F0P6E7CEctkEyco8yBZ4pqtph8+RkfZaFuxoYqZDXeJDT06Zi7/x8tktYXEUgaF+ckVg
         WP5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336543; x=1797941343;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=CsxMr2/y3OktOHJj2+wIgk5BgxMoirizFyW2INeFnrVmIXR5EAQ/rrsFpfpl578/vy
         ++Jf8qM73XWmR2VbKQmRdqz7oS94ATAoyo7hWBQZyWcZtAhYN/WugZAOukvE+7cMXFfY
         DK0LPVtKnDt+52WEi03lny3eK6ZdpoUueiCv+xXvu5/WHosUL8QMYJVFNiMyTqtCZrSV
         FWzKrEEPzSPZbMDUeV9kFfnVst2FvqPhdW1JbYTFF5ljI/SHRW5NYnmszH3Fq4GQ8Yez
         yeBUK7Pq78CAeXUpb50rTnt7wLLfX37mz0t35BpzV+u8eCz4no03/lbVKfBRCTU3jaY7
         SGDQ==
X-Forwarded-Encrypted: i=1; AL+hErGdRVADlrM7tetjjuAx4yCe31EsPexnwYNBWhD4M2G15ODC88Gr2XIiYg/7qU4x+qdQWstbcybktmPj@vger.kernel.org
X-Gm-Message-State: AB4q+uE3lwGKjiVrMcE5lDpJ7efMVMwbN9YWFtsgvlm6qtD7euDQiMc0
	3X0ew5PiQXmGuLDBRFlxaUt42kuVZ5Fjej5fpgvBRKvjcbefjqiteqTUAhrh36eHPLpIWExACSq
	XNUvldsgTZc9Ggi/uJsitK6nZ/6kJTeLLMAVikrz39LUwJ/lEy0qJ6eBsjVxfjmEA
X-Gm-Gg: AZFdTZeyuMishXWuK7oyYQ6z1/o9AqUIjeSOiiJlbdJamdAeuD5gbYRnXzZJVKWne4n
	yA80m9zeFIamJKwTSm63TYjGZ2fKENvxe7zzX/6Jt38WOrrWMVLlmjy9HEU6xHQuc25dzLx/y4u
	oWbViqXCOgStxrXOWhYSUxuFbBkCoOtWXWBg+BTDSwReniPZyZQTkn1EqDuskKDPq6ZJqitdGFs
	zUfDnuEoH4fa4wq1iMnf+nzMU2dLEzV0AuRluabbVBPm/IbXQsD9LAcAmhpsd6MFrHKT82RIqE4
	dl1UOMppg9ELWFr6MmEifIH7gZJXlcsdZmdP0zI+911gBUlixO9K3WatlgSv69YOcRp3dHha+at
	EqXl6DMs61HSRwA6wcfuFzFtTvOCcvhQvGXp+JVQiukGBt7SXjEXZiwm3PJOqt9SnmvqoySxd5B
	oBTgE=
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777278a91.34.1797336543433;
        Tue, 15 Dec 2026 04:09:03 -0800 (PST)
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777244a91.34.1797336542886;
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/9] Add CAMSS and S5KJN5 Sensor DT support for Qualcomm
 Hawi and Maili
Date: Tue, 15 Dec 2026 17:38:47 +0530
Message-Id: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANAtIWsC/yWNywrCMBBFf6XM2oE8ShV/RbqYpFM7YFrNpCqU/
 rvBLs+Be+4GyllY4dpskPktKstcwZ4aiBPNd0YZKoMzrrPWeZzoI5hIHoKRkioORdFzZ0Pr7dm
 Qgzp9Zh7l+8/e+oMzv9ZaL4eEQMoYl5Sk1LdLiN5YN7o2Qr/vP9RLhaOWAAAA
X-Change-ID: 20261123-hawi-maili-camss-dts-3e61b43170a2
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=4145;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zO9w8q4fC9yZaptLLQQuNdWGoTcWkWDm09y6AgZ4ISQ=;
 b=jdLieIGnrZN8gUCkG0kzBjS72bbMSzvcK9//bvxL1IiZlD988E95vkFZ8eEgtFGgvuMgu/lyP
 YYVmstnkf7eAQIblF0btsMb2Ddo74q48HswjlXXd3SLYcOTC+9JbLdO
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1ErUOm4ULUUi
 yfMAzAL+j3NEgF3lbU0REKBVkFe4Mc0J+TJKatHQflM/KJ9ic/XbXhdifJECtIXLJ0bhLoAy7Jf
 fqfJc5hiSTE0pcGSOwks3NettCSLm24=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212de0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ETi28isEjJcgAAb20b0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: PeeIUHtbTXlBkTNYCo1sJ1ls-ruaXTGs
X-Proofpoint-GUID: PeeIUHtbTXlBkTNYCo1sJ1ls-ruaXTGs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXzq6xEM8ht3wT
 KtKE6m7+GHfINNlo8+kBOK24SJd7XLkCFbneu0/wLWKmlu98/QzMF1z7Xx/qjsqRuyHEqOXGf9v
 5LDUU7MKtDCzKQRsY6+2leIP8ipMeKPLOblq92XWu8Glg8fhTVIUEMZ2TPgriMFWvujNcn7SzdK
 aDGmRWK7/Byjry9q5DQa9K05b4GrBYwZzgZbJIbkZDGGqDYBWX+fEfb8uUStkTj3cKctCo6+84B
 NVunmkuhbTGC1IY/2XZpG7KeeHRc6P0RhSEYtk6j6RDIpL2sQrAsAakTZcNyLFKrE3Rx9vlhWya
 xwuQg4Ogi4lN2GuKfmYoMqzLBSz+8KS4MQsu5AjSGNm1nMGi00uDhySpEXMwdUbPAvEXcop2pvi
 FspZFUyz6pVYVIlxE7eh4g1VTUcB22Ww2/x/nqfI4jPrWxMTH6U9E8GmdD4u66r6UKZi7XlAXYD
 hdWEnBV1PHseEyrJd4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

This series adds camera device tree support for the Qualcomm Hawi
and Maili SoCs and enables the Samsung S5KJN5 rear camera sensor
on the Hawi and Maili MTP reference boards.

On Hawi MTP the sensor is wired through CCI, requiring three CCI
controller nodes to be added alongside the CAMSS and CSIPHY nodes.
On Maili MTP the sensor uses QUP I2C in its default configuration
and requires no additional rework.

Tested on Hawi MTP and Maili MTP using the S5KJN5 sensor with the
following pipeline setup:

- media-ctl --reset
- media-ctl -d /dev/media0 -V '"s5kjn5 0-0010":0[fmt:SGBRG10/4096x3072 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy2":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -l '"msm_csiphy2":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -c -I -n 5 -f SRGGB10P -s 4096x3072 -F /dev/video0

Also tested on Hawi and Maili using libcamera:
- cam -c 1 --capture=10 --file

Sanity checks:
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=i2c/qcom,i2c-cci.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/i2c/samsung,s5kjn5.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check
- make CHECK_DTBS=y W=1 qcom/maili-mtp.dtb
- make CHECK_DTBS=1 W=1 qcom/hawi-mtp.dtb
- make CHECK_DTBS=y W=1 dtbs

Currently Depends-on: I2C/PHY/CAMSS Bindings
- I2C/PHY bindings: https://lore.kernel.org/all/20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com/
  Status: Waiting for maintainer pickup
- CAMSS bindings: https://lore.kernel.org/all/20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com/
  Status: In review

---
Changes in v1:
- Rebased on next-20261214 [Resolved conflicts]
- Not an RFC anymore.
- Split the DTS and defconfig changes into this separate series after
  sorting out the multiple binding and DT dependencies. This series correspond
  to patches 7-14 from the RFC series.
- Patches 1 and 6: Rebased on the latest I2C/PHY and CAMSS bindings,
  added top-level CAMSS nodes, introduced Hawi-specific CSIPHY settings
  because the Kaanapali settings are not compatible with Hawi, and used
  Hawi as the CSIPHY fallback for Maili.
- Patch 2: Sorted CCI pinctrl entries by pin index and replaced
  `bias-pull-up` with `bias-disable` where applicable.
- Patches 3 and 7: Sorted MCLK pinctrl entries by pin index and
  increased drive strength from 2 mA to 6 mA .
- Patches 4 and 8: Dropped `clock-lanes`, as suggested by Bryan.
- Link to RFC: https://lore.kernel.org/r/20260923-hawi-maili-camss-v1-0-cbbb42e534ef@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (4):
      arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes for Hawi
      arm64: dts: qcom: hawi: Add CCI definitions for Hawi
      arm64: dts: qcom: hawi: Add camera MCLK pinctrl for Hawi
      arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP

Nihal Kumar Gupta (4):
      arm64: dts: qcom: maili: Add CAMSS and CSIPHY nodes for Maili
      arm64: dts: qcom: maili: Add camera MCLK pinctrl for Maili
      arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for Maili MTP
      arm64: defconfig: Enable S5KJN5 camera sensor for Qualcomm boards

Taniya Das (1):
      arm64: dts: qcom: maili: Add support for cambistmclkcc and camcc

 arch/arm64/boot/dts/qcom/hawi-mtp.dts  |  73 ++++
 arch/arm64/boot/dts/qcom/hawi.dtsi     | 649 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili-mtp.dts |  74 ++++
 arch/arm64/boot/dts/qcom/maili.dtsi    | 445 +++++++++++++++++++++-
 arch/arm64/configs/defconfig           |   1 +
 5 files changed, 1241 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261123-hawi-maili-camss-dts-3e61b43170a2

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

