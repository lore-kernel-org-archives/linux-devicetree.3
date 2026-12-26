Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313963;
	b=e9U/tNv5juzPc1gcFGCbQTUl4SeISpRVjzfvRpzS19VbmqHErYcdp7LqYeBAtFMrS5eq
	 NvLo4CJPoppnh9b/WtjhuJXK4Ye515gSKZFm1+8GWBAMPn1hAPnyMkkc4R9PN9n+JisLm
	 P+R97Gl7wH+2d4AWdt6+r95pRu+aJaMweVkO5yNOYFJHzGWw6w4osuFfzlMpHc/xeuOYY
	 Sc2ctD+jrxQAWHpYPsGL5eN4zvYrLy6EWhWrWKhpTU/s3YU07wLKesEWU2fpNPhBKGY8W
	 VfVX0udxXe3iyy3bEtb63X+d5yEasFCffnSeS7a91fLAYPO8262N0H7gzUCbFrtPYxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
	b=d4YvyvV5nVnvVZE9SAUGrX9e31SnNn9CxjKXNDFkVGp6MFm8BluxoT+3QB8qj1l68yk5
	 CjpgzvOLGNhfDbzKrjhOTUwcsmK2kUzJgEKkHnbuHSZmlRy0hcCpseBZHKwRyPC1LN4q/
	 8wAbRuhnOdFqLR9HmDkPeCsCONqd3/hrluZ4odID5HL31j3zOMTwpzizHfdOTrrm52ZhC
	 3hDCFz0yyfEANPhCcuf+Bl/xfo2Nd6Wq7ghFyUdmJ+KTF7CoiWFKIa7oTXB0PAvXHMZDW
	 OhrorpIkn2IC5e/49SfPGrWTYtAd7gNhX8VGdKY8kxxOTAhJDzfTHy/2UDRetRASpmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B232606A322
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B232606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGusv52545988
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=; b=Bo8ifxbPltTqVm7P
	wKYomXFmd0p1AiuMRMZK7FXIT6WjEq/HRjdpM6faxvJRuqpaXDsVvVZ22HV0R54F
	KRDBxdrYNcywqmzn2MC8348NZuQh9wYg/bcEsdSyC05n7/iJeKoYkjK0efMNpvYi
	Vn6gxWb9C1RcELjS4tFOFHHZFYdmcqdNPiCOt6skkLXQnJGXluEYPiF+pc1lh4HG
	y3dOUEvsUcBM13290BJbwXjf1EIn5bka05RxjDhIPW6tJ6HkR/KonVpCPRuwJ0Sd
	j7zP16ZaWbBk35leByE8HM1DYeZYej5UHoVd8BayHuldbgDqBm6Xm1kwFEdP5VRG
	3vwRZA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrhc4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f51aeea895so58140975ad.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 11:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313961; x=1798918761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=EduaRsp+Ye+lQd92637BICQsV44AyaLmzEayYMjbvzeNpKXdQ/ECGCZDOhRYM781dM
         0TSCi6O97aVEc8QBPWwSyW3LH0jlCbk6O1UhHmLELmpfpeYht0ACduL2sbdv4wc32Ge8
         gGvrhNT0fFfFnFpj48qRvNs5lm4BF13UK2t9Kcct6S4JcjT/3QOzEXRNuvAMtk2gj+4u
         Q6d4higjcmC90bX4/d87UTwhX9O6Wt4KmdvTjLHJWWLf0WmzqEqVzbSkm9qyal6d40VB
         TRm2vyDPEfpmTjja2yp91W1iHXpXBWOMYnwnwkHLa47kAvzBBrhG3b6+hoCSFOg+LfJz
         /EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313961; x=1798918761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=P8AtDSYj+FoJA9IyfxctASm47kXh83SxhfSXi4hqRQUc/YXKuIk13CyR3EaOXt5rMv
         7eQ2vzJeu5ZAG8yz9iWL/I/99BPA4FtSraMdP0W8d8U7oBfiGn+xS2Vpx70qQcdgT477
         uaJORpZhezf81KcqYNnzXKYvS68QB7/180g64tttJg8c+pgm7sfAg0iucLk7sg7satRM
         QgWs722x22WM7zcgOKD3L4empvCSU1j+BdvC/zyxiJ97Zk4KbtlIsEpU5fGV/XjCFN13
         7BRpd6thMaK59pzh7gy8w85jP3/GGD5A0xZ1TRxjDMP4PCLuyvuXXJQarYAKtb3Nb787
         GISA==
X-Forwarded-Encrypted: i=1; AL+hErHPp12chjasi6zi/hMAThG/3L1lUmnE0SP0VOzYfB/pzk9Y9lx/S+44ScRhXdWu8LT+vGMRkuzh+ly+@vger.kernel.org
X-Gm-Message-State: AB4q+uFaJWRylISXunfjHnXrb/5S/3pFJ07Eggl5YpHJsHSWlBx45kek
	wwPCIPZRpZZ+W2ficwRc2PC6SZVR5Tq8cB5LFcOmsCUzWy55eYfh2s+Le72ssbPRAldWAEf0wYD
	ilIo7p0ZtMAAGgpEhg2aLZrNoSvbwmsvqlqoz0zTxF8J2GtXUhgdF8E6eT5dm05fFa9qzSymB
X-Gm-Gg: AZFdTZfunclVK78R3siygFngzkNAS2Tk52jPTlsxX8vmY4q1eZVV+4XuxsSRuRzibza
	Dj3kcOuxoBoOmo5v9qkTY/+UfEVPPg4zcFh3LxI8JSXrEJ9gzZf9VyxCwXTSn4HdsaMPo2NXa3I
	qeAuzXcmKFMURMwe8zj3bt02LBrdVGd98GPGUsK3h9J3k4zvE4W8vxvRtnggh4C6W4VohoihWZ/
	MWajgHJ/OzAuivhtRR+j7V5f0YQgO/H0WaiKfnvRhtYu4uw7RE+Ua9GLPMLy0kIsV9fQztVpy7c
	ziTdvoGvBikCaz2PJidW8uPvuj4xRcAuqr5l/QZID4mS8Tpm8HgsDYltnOdE+C2xFeOYXj219qv
	THH3n6snD5FLsFAMjwnqPgZuTIAhj6xnvKuzq9KE2ksdFRvnDqhW1+5Bi6G0m1CEFSn4G2FKWL2
	TgBT9l8dZhHzBMGU2ETwQ=
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221405ad.53.1798313960802;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221315ad.53.1798313960378;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:53 +0530
Subject: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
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
Message-Id: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=881;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=5T9U11HIeU4JUelNgN0OpUd5LxSuRWkQffOdNvxHIOc=;
 b=mxTN+DZeXbiAFM1lvwMdjwA3MyayvTvwWO2BOjgEAtbq8LWNjgHEKiDQXnVcVR2/UiamBISaX
 hVBP96JH8sbBgw+40jmhsVgHprap11RblJq+L4bdAjCfRA1dgeIwE/w
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b3017e9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=LY8UskAvO7GVwCLl8fAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: Wr5DO7Quu6PQXSLA8h0LYYcAg4iD2Is1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX0EVYPkqKiTfX
 HuOP/G85eWzC6ZyEQe7CZKStCISqNkRW1LX5/4Q4WU1CqBQ+64AUbRRRhTYuEAw0sizXfF+8QHo
 b7kE2hjEOH6uiluC1eXP+Uez1PCgnFA=
X-Proofpoint-ORIG-GUID: Wr5DO7Quu6PQXSLA8h0LYYcAg4iD2Is1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX8b0HNnky+svK
 3wYvxXW7LHbAOg1ZuiQeoayvmeyZYrHL6szfPuXBypm1QaYmtXhez4buLGLUG5XlGzoeUIGqlo9
 mQI/oViwNjELzH5WztQIlj0tUhdjfV4F53kmEU71I0sTZHZ7oxMlQ1CBaIJI3mHhZ+pOHGJqkXp
 gR7Ew03QCj+dUxZRecuueVyGe7KVzkDTjUjOhP+V063UHRve6iEJF6xIqpcJCy7BavltDekpiSP
 lwspZaNNDbqbfwjkULhJLifH0NAmK1wqAZX7xpFy7D3gTKuBnnGv7XyGOSSuemUduY3p0tXv3f3
 zeZdk0jPaB6/QHXhK/6ytsjwHUsvqAhkbfrKWbVgUgGhVlB1V9vUPHMg0I55Xa9VAhcQkIk1J9R
 41976nMozcwY9v8sUlsW6AJnszbhS/dOeQpQHgp8CwXSw4HArgbLgCSH9gdhJFHXvhKuCkD+0w0
 kgNmSxucUV5lIL/PgSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Ram Prakash Gupta <quic_rampraka@quicinc.com>

Add sdhc dll-presets for qdu1000 target.

Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..38c557bd2754 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
 
 			bus-width = <8>;
 
-			qcom,dll-config = <0x0007642c>;
-			qcom,ddr-config = <0x80040868>;
+			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
+					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
 
 			status = "disabled";
 

-- 
2.34.1

