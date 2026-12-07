Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614714;
	b=1vWcKgwf+l26bfCxm2nKXOejPcgcpLZX2cOw787Vobv3Qd4kp9kUCFt2NmR/RzemBFlD
	 BhsF3hOqcCF7wS395GbRAu2mF0erSUZlKSlDxGcgxeKh05OmdMIiRNpcO80nENuE32K1b
	 IJ6Unkq5TSLN4YMOP92cYBC5AyNkV1l2gJo4rV2mkpgS/+AOAGvXhk34bujBgi6yIzQIB
	 /Z+jhSTrbZE7vKNB9rFEPpo1mcVpyy+yrSNibClEb0Pk8mDXYmUdnPncG7kBxON1dzREg
	 8quDBEr0G0wML3IGj6VYOE9paZ4083TKQp0qIjgJ1CdHXps/xQ7xEZjF8BR7JG9Bgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
	b=Do+xvTJ1JwDcJSZcZhoqDo6nKSvh91aT+tXIgOObRBFqVgwYfIpGsonnh8zziEMCH3AA
	 5OdGn2bxTbzljR3tQRBogWRqY0D5bp+p/BBlZMqD0RpV217tCPcMPbLlQoOv+PWWu9/T9
	 iNifq1sfcF4cyTAWiyi9zvObAiNy6JJFcpq0wUr6O8scp2G/usWbpim4hSfiWrgVNpD/v
	 kTJAL/jQqv8MRKLauIr8vCwuV29W/qpdXDL7kMwRalQDlue71vE+XhDGT/IMgjpxBb2Fq
	 GyiW2kX8889PA3JjYcGmJgrugfe0XqtxgKgK1pquggMifdP9LQXj41ClUxBBdRV+Gtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E567E606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E567E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73QeT44080761
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 03:38:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/8KMjOgWQQn0eh3Tl71qs5K
	VhZHLAGoFDPHdiy9+EI=; b=ZiTtlwuoyqBdZLC4OMwvWwoi3ZePHzPtI+kMe51G
	O9MdK5YenA6EISbbMuRJ6M0jiasQFbglGwLey1cQ4W79fMpnCN82n4ULX0QDq8Gf
	BbZCpcfSVMEKH9EJTTjMPXNDDBkxMvKMDpJEcYy4Djeh4yVV7Z0qao4Hvdac2NSi
	6ma9+fHSYVpVypU0ucKuw4Yjidu6kEjL5CpCxUAuE32CkQ79kEgmzEX4zVvwRI/z
	GZ2FluuXXrQbZhrR+u0eCusduiT6nuVcS3EUT6Wb/YiqSfC67+DqqGvNl3OiXJws
	lluT29xtWLISN/1YR21bM2J5C+uznSg9QRlFviPkTN0Bfw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr590g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:38:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so9017380eec.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 19:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796614711; x=1797219511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=cqy5oNSoS6Fprz+CIqq1vfTBYg+KD+IJrt0F9h5ANS4RBhUBATTVfB1oW4dYjuL17L
         VVn15juJTOt1pH4Wj33hrbJ/elJdSd/7Qu2gYcAkQ0AJo4TDXItXVIe6OKoCcq6gFxBg
         ROidBUl6Yrhxn/2oqyDNhl9Oo5fdYzYLif+Yh2oAylI4mt/Hlg82PtotzluPsD6tG6bG
         7iYGQ/FipXRCG8pBXmrh5ISBHxxRSpUdKcJS00BVmYA6dcu4IC/FNs1NIieggca7p6Ks
         11tLbBGlNFvH3SAfU5WDDLBQVC8pG/Ji9VFIfjGsKGiDmvTCwrQqzsEsIv+t3MOg4xiX
         uCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614711; x=1797219511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=2dw7Z5M8ZstgOjcBLlRsycJZR7SCYnwLZbsct4YjMIkh6Wdd5smRtaGgXqmd0nk0aE
         ylVjj4r+IoTaOBS5sPc4GY740dYGN7AX3kWLfoIv9E8jWdaEmAcnAX6iB2yNgbnCWcXR
         E5byB/A5T6vEjlxju3o7kHfOFe8q4YB30O+iHb0brbw0kBFjbkgaX1/rfZNsrHM18+Bu
         4oDoOd0+BmOU4UaOnvwt1veoDG6VRKhzAACgKQ7ekda4Lb2QMC6lrdicVJkpZk4P0JZg
         C0mv7mV2QlY68etGYsfpdZE9AJ/NWHlF1NNeZmdCGQPnzPFwrG54DOn4enlYT/UHU4+X
         Z8OQ==
X-Forwarded-Encrypted: i=1; AL+hErF7j1vtJwhoo9YZebug7zTfpxJmWSW0TgtxuCWA/Pr9jLmlS6FOBLawO4VJ6u6W1C2krKmRfUuX2xIH@vger.kernel.org
X-Gm-Message-State: AB4q+uHvZrkh9s8wF8/e1NHZKFdFgaVU0CF6H3E/8f+p3R0fFs6XWgOZ
	lZnXIAFvKAg6Es+ggRjITTdok/nxIaXK1AhtxFpeAx4+JoXthHVkQbFuL2BN/IcMCo8gvhiNAIa
	7eMAGb/cVor41aRjJjviZwkkZRKMt4r0lKJSfBx2fIvlN2AcE2BfgJT5ko3IokAUh
X-Gm-Gg: AZFdTZeXT1zDsmajc8cTID4CInx+LSfGsGl2L92an/AjbAn6Ay/w+iCaCTjmVjSpAx/
	DmK4dqS1TV5RsghV7TDnyKzQ2JMt4IWEx+BY2IOlSNKMPcokh6L3/4g6NquDMwe8GUEvanBKiXp
	hsU66B+uu5Y4PZQwlFm3AQCajbknHHG+WzMgbxn3FrBKL2/pn0y41AVHEmCl3utedyS2AazZqp2
	ZY/tui79+c5U8N+l3xdAY0B2ZhBC3KCdSFAgmJ/cTM/Mtl8NRVARNHgtJNHkwp9NpS1NC+n8SJ5
	z6dJcqo/vXQXVXtbLD1hNOGuz+rtEDWezKP5CXKW4XMvc5eZSwFggWFUxj4P1GFsDswehhUGNHf
	JLX2ctQo4myPV7eD3iFIFi6Zv526CJ68kBhB4QroY4pP43F5UEkGEtxQIN+kUHFlpl4hxZLYYxm
	CAip0kAFRxm3pyInKUuExHHw==
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399502eec.5.1796614711352;
        Sun, 06 Dec 2026 19:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399454eec.5.1796614710775;
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm40841154eec.14.2026.12.06.19.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Date: Sun, 6 Dec 2026 19:38:27 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: joonhoekim <26rote@gmail.com>, prashanth.k@oss.qualcomm.com
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, yongxing.mou@oss.qualcomm.com,
        tapas.rana@oss.qualcomm.com, vkoul@kernel.org,
        jack.pham@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axYqM2-CCdKJMysa@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
 <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
 <20261203123651.1186-1-26rote@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203123651.1186-1-26rote@gmail.com>
X-Proofpoint-ORIG-GUID: sMo4G3i9f4Amk3gfO_uYm9OuzM5Yl2rF
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b162a38 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZBDXDFpPSozQmmMQwUEA:9
 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX+Jb3UVH6ypIA
 0iBk5e+WIKdtylh+lX5Ibfj9s8uc8u1pfPgtfDAZZecp1qrVwK1VTmHRqOYIUW5y5GDyzOgDfcV
 N6eFadrE3VlSFZSwhTP9hFqZpnSYkyBj7v0zkDGKS175YPs20Tmt6fqv61xFPzJ5ydKGV9HBkxe
 qUm42AuvY4qSSXZv12XTOqI20JW9yXov5O9OKGLt44Og1IzrhNdK1PYg8CG1sI+cWzp369pP/28
 CI5c4n5mgy4XNdYRZCmtOTAeFrPT4ToGcOXFnYLnH3hiqqZf8pTvyGXmmbk50cQz4kLMGbFgF/M
 kqrwRo6cHQW7qXIxnj3WkMJw+90fXJQMHHL7wN4UOaaA9nkZrGjfXuxMivQrLe9hAzvnxUGg7Nz
 FIDGdlagZzfwfqT3ngEDHgkUBBBPQfMfuS4c+sHyU7znPEGtp7kQ3GfX2NyZlqwNB2iq1XZMgIb
 N5hOWKxNPM44JRJOHfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX6mUiG9UUF4Cj
 3RvJLDzjPayQki8d8OnxLbdoV83TRtBH5l7H1kWhyVgEwDIq9VwyulY7+BIZdpOBmAF0cXrTQYC
 ZqSJ5asCSdZR0lFNDueQRG1aFuhw7vk=
X-Proofpoint-GUID: sMo4G3i9f4Amk3gfO_uYm9OuzM5Yl2rF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070007

On 26-12-03 21:36:50, joonhoekim wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> On Thu, Dec 03, 2026 at 04:21:07PM +0800, Peter Chen wrote:
> > would you accept the notify solution from PHY to Controller? If you
> > accept, do you want to implement by yourself or could accept that we
> > (qcom) implement it?
> 
> Hi Peter,
> 
> Yes, I'm fine with the PHY notifying the controller, and please go
> ahead and implement it on your side. I'll drop this series. The
> Kaanapali DTS patch that adds "mode-switch" to the controller node [1]
> is then not needed either, and the same goes for Tapas Rana's Glymur
> patch [4].
> 
> A few things from testing this series that may save you time:
> 
> - On SM7250 the clock selection in QSCRATCH is lost in system suspend
>   (Filippo's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" [2]),
>   so the controller has to apply the selection again on resume if the
>   PHY is still in a DP-only mode.
> - Plugging the monitor in during s2idle woke the tablet, and in both
>   tries the new mode arrived after the controller had resumed. I didn't
>   see a switch while the controller was suspended, but I don't know
>   that this order holds everywhere.
> - "phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode" [3]
>   (not yet applied) changes how qmp_combo_reconfigure_phy() powers off
>   the USB PCS. qmp_combo_typec_mux_set() calls it, so it is next to
>   where the notifications would go.
> 
> I can test it on the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the
> setups from v4: a USB-C monitor with an MST hub and a USB 2.0 hub
> (DisplayPort over four lanes), s2idle with the monitor attached,
> plugging it in during s2idle, and a USB-C hub with DisplayPort and
> USB 3. If you'd like it tested there, Cc me when it's posted.
> 
> [1] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> [2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> [3] https://lore.kernel.org/all/20261103135051.1668-1-26rote@gmail.com/
> [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> 

Hi Joonhoe,

Thanks for so detail information, let's really helpful.
Prashanth K <prashanth.k@oss.qualcomm.com> from qualcomm will implement it
and send patch set.

-- 

Thanks,
Peter Chen
