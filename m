Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232707;
	b=ZKIyv9ccwyttxJVR0a8HbE5ox9A6qx8ca+3AgJYbMVQwoV8AvJ6tbIoNbeyI6jbEyYFZ
	 /54bPdvuT/yqO1fC9f+XIjn5u1YbwbweIIt5GmPCYkzsn5r5bskX6Kr5TtnrFUegg1Xmb
	 MAoWiDTDMMacOe41CcZq9JEz2GD5fhmLtC90wY9VsHSU8GiSjvUT3p88efQTfGWYFZPUb
	 3sPq+bVX4MAknvhJu/boBbI7hWeUCNrbofSvgQPR2aFdoX1Qn+MDNk2jIrVuvqTesHYCk
	 CxzLbibYsGnTXta/53SkMVdDWjMIgGS3m15QLX/i4ZJbY9ULs2oBkr4M4zLQGXjo6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
	b=Pi/+/ru34zujOHmMTF4jAP7Bw4jSzaSVYmBInQRHtORKOkR/1oOgOTupIu48RbLiAjVn
	 XxnMofp1Qx4NNBPT6S/AP1PLpJDW/x2vziVDE88wYgjbysHUOD1Adsfzl4M2axFQjutC+
	 00fMVJXLfciyjVN/VmAobU7dWy1Hd38UfXjr+lE1bqmdW2Y4Uh8ceRjWj8/mlf9gqqXO7
	 LFWEj5AWWRCrTenk2MaDsed8qB80TaT2PeJELHSqZWBFhTDNkUpqEd3ujOnJeIcRBNTG/
	 yNjzlndQ5Xv3YjxksqzXBmEmXjKzhMdItLJh9DmLHiG/+nmDriZleZjRVlCHQzxMO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bh5Eo+fY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEuUWCHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41570606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41570606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bh5Eo+fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEuUWCHP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f0rs3970537
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=; b=Bh5Eo+fYix0hfhWq
	ZPXDc8bXY+SHwtnfgt1XZBwjlxzZGZnWAa2rAhw8ozLkMnQn4pMytrw6sYXf/Drh
	oc4WzGbi+l5zfWHaNsowHjl+bziQGaJwvDsQ6PYcBKI4kC0NRuv3kFynn++nuAhT
	wjCd1q3JmQjgCYMLF1w0RLbxUSB94QXk4+Ff3oqFdu0966rI9vHWshWyhjzqFohD
	sYMO2oWM2Zknjao7DB1WhCxiHD9booAdabcduxx6DcU6ygAHX2qIKLdH9Awdxxqz
	pPEqi7JHhMtW+SNLJ5d84Z7O6aSQQVNcLq4rkKB2D+p096YuKeOl9n2q+ElQKZHT
	YPJ1yg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcsq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:18:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so7601062eec.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232705; x=1797837505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
        b=HEuUWCHPkScoLj8PCqZCDzW0ENCp6VUoelafYwuZfmVkyvO+UBFVcaBYL1B+9M9y/h
         67b867xj8PuOGSpfOVcrk7SoApdclab4O2i78YnW6kvmxb+F9cCCElqn/jdcY/cVHvhH
         aOEOQufnC1IkAq3rZ8h64yssuTLgzp1CfQPU24upPabbiFbMlpJHd21yabHzQiKo7Hqr
         //wZs2jigQCNGdRmGoVDatkNbMO2eo/HFqGcqYnEEQMTTWbo7hd5qJBN+EhnAVHYczGN
         v7chaoib12dMhEv3f8qootgXBHuY1G+AqL65gDPM4JfMLF5Aq+GIy99lOg6W8ezBZIAD
         ziuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232705; x=1797837505;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
        b=gJB8B9hz/+/Xge6mBRrOxKK/FKaHO8DTgIqA0pGTNQ/bfyaSBVbjcVR3Dm/rBqw1dl
         ZYnfO56Oyvi8EghffUhkrZzCpeBXlW9gHtLGJrTOrbADetIbHZdFFPoN7LxTuScNJYhs
         aL247IeoTYz4mn7waZ7h257XAbfNTS9n/B8hGDQ1MjUkkAiosnpWKF2GKCEzOcog3S2X
         OPZXLOts+MKsl4V5/ta/nvGiosEhwtKR8GKooRRjAEShJODwMH6hageZ0+eonS7Sik24
         qFKzlLA7J6b6wldlir6Ea+y5IfJ9rOzASFjqdSZZYpBlZra8Vau2Rty8Qb5R49U1GCCk
         fRWw==
X-Forwarded-Encrypted: i=1; AL+hErEV2+rP6J2gYstTR9m+tNS/VAqJcS3jWUNm5tIKybB/WMCeQB7GH7fnZ2SR6CEVbjYIgKm3LNe6XpOR@vger.kernel.org
X-Gm-Message-State: AB4q+uElcCLUnK3WxCE8Y1/IODipiMoSXycYapmBIAmrJQ7lcBW0YRiP
	lH7GRe2tU8VpXIHlRlkGBZLCSrTXSHukdVo+TSD+HcU5aZMREWNqJc7Pv0LTqzpgo4MtVYtuFjx
	ma4DJML39Wf3/VwxFxSLghOauwLT7rmiGMbelPkmb634HzrIRjuneR6YAVZdWVuv4
X-Gm-Gg: AZFdTZcqvEMxSGeX4ypysOnv4chBCuyP71pIQS7zBbDjJjkEZkszn5a43Xk9oOTF25X
	EYYE/NGQrVIwaJonnV/ckiL1ibeuJXQeaOElJc763ui3GDkciIPKyypTR6iZCdlX53sls5TQP6e
	E+AZwELuVC432hp4X9gZd3CF0UEN5PWvvJBxfLeAxHEl6n1oAfCWCF7gIWsRC/AhsxD7XFdV81b
	a4m1M8sQO7FdmdyCHmaZPUs82PCnCnuCuD3SmvzdHRF4PrYCwSnR2dDKjb8KdIThBf7qIHdHjjY
	Ve+BuF+/eCf5o5w07idv/eH0P04N/1wopsQQ0DQfempN3Etto14Xa44Brl8kjV8onYtLkkkO13W
	6E2S3A7TPJTcwo3gvJh5EfIvCqgBOjMnYx1HYOJDEe8AFlqxbHW6kSLSu0x4csrEEqw6jyWikKd
	6nzbRIUJC2JihHIdVW10+4Wek9brZgXMushak+
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389fc96e361mr7299593eec.29.1797232705229;
        Sun, 13 Dec 2026 23:18:25 -0800 (PST)
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389fc96e361mr7299554eec.29.1797232704543;
        Sun, 13 Dec 2026 23:18:24 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:24 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Date: Mon, 14 Dec 2026 15:17:06 +0800
Message-ID: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX0xgO5Os1Jwof
 E+dYYsjtRtQYlOuFtNAoQ2/FY+GJQT4iyqZ7CvRD3JFMwXGBAtl6Cv4EqodHLpKsljgiW8vjfuj
 R47L8e8Tbxp09GqSXMlpCaAs5iX/hTliEK6nV7lu/RW+NRlytZUESKVS4TcZlIcgmA2TdCwZEV9
 ZVPZ95fhLSIE1+UKgJXthcw50HTG72viaZslXcC/Z+fTXQLb0Cedc2tSxk8O2H23mn98pUyNSYO
 EcSy+jdzWUM++Y5l3F4t3zT5Kdei/HHk/wxRoJn93ehRe77Xmw+dJsTrm3IDhtvXeso18HI+FP2
 eBYenC+payBR9rBxe8EXZCX4FDQAD0rjRIPTLk+vQSzVCqakTDWZ5S6P0+HltZoKdKrZmxciU0F
 X3MWHpfb632izA6bCUTgIDpLKTrzwHSZt8TjM0rrKVNfkQdTy8Dwdgh2Z3XW8QckqKs78xV0EMk
 SKy8PsaHt7HKSljYqNg==
X-Proofpoint-ORIG-GUID: dKrHmN1LxdGW2vCvbuRvufEw8Ty6OdF4
X-Proofpoint-GUID: dKrHmN1LxdGW2vCvbuRvufEw8Ty6OdF4
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f9842 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RF0DpVfAOTr4-BxIoAwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXwF2dkgy+r7B8
 U0wMCC/urp/03eKT5ECx5i3m7kXHD9ePorR0J1/fjiLGdM6a7h8tdGUy/JtJGQxyXvFRHCjLJHW
 UG8sOmL1Bl/hmZRac5OYsfDasia9hD8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
with the panel ID CHR 0x408c, to the list of known eDP panels so that it
gets the generic delays instead of the conservative defaults.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 66bef06f2c5e..26c288af9ee9 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
+	EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1132, &delay_200_500_e80_d50, "N116BGE-EA2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1138, &innolux_n116bca_ea1.delay, "N116BCA-EA1-RC4"),

-- 
2.43.0
