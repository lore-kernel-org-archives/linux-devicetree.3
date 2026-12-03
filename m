Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309425;
	b=HioYxXfHrLH/spGQ7iMrZpVK0yzaiNfa9j0l++AIc6KeqI4964UrUmhhfi020dSjWlV0
	 Zn910LcWGgHkzN9j+3sjON93f689Izch1a3YhkBtdkOX4Hn+xxORDBV9NQff+W6wlIJZS
	 3PL2BZua5p85QvEIHLVbYjYz8eIrvcms1RfrTGQTZUvIc4/fiyqntlBKfcJ+bS3Zb6XDh
	 Kry12TUOIL3PMzJQZIrBZRtQIjtxwP0c2rfhN4Vp3KaI5YVNOTS+4w2anYG1kmhLjtFWy
	 RShOqGZf65oItUn0eiHPV0EGGoblRhVFdr2/JRomEO6bpb9WG3RY/sP2ycIB4UrLU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
	b=CKX4fuwoceMfXIuUBV7HkEywCwChUEfkqtIxq8ErP8DqpFOkRa7UlKuIYVV91DuWkLeP
	 UVnFGqapnJ82NmDWKtkHGR4ICFepv+YlWvyePudyh0No/C2KKSSAJsx41YIlTDl5+avZ6
	 ZcRIJ/iNjrj2dCf8C307m7IqTwgR3jsQwS7up0VUJpksnb3hh+DBvqIUNDedMZGfPCWoy
	 I/Lg4rtZKDLOjalh4GOL477XdlcKBUzSbf1YvXHzSG90xZdLGWCsKWwjq4mLjLSpy9Fv3
	 MDtRF1Wwcnc4kaNhfMLHCZJ+muleDh0F6YhEsYOvZ57K2DenlNzhwoBRsT6yxX0noZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B5F606A335
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B5F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYM4Z934710
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7MCTlJ4gnW6mTE2vkhovlgFw
	DPnaE9yXJK6BOpICo1I=; b=ROZfC2Nvcu6ifIwQANKe7eO2q/82j1meAXeNgH3S
	6TGA2uCGjg3tNrwKBBPuUg05e50C+atgsFW1P7sYCUQNAOCQyQ/pdhKyr/7qkBiU
	dRYKiUND5MRLFWPQD2JO99U3wYpgCvkl6dOKbb4A2S7IHcZViEuFCneibNli05+g
	vMsiM8mjSn2j/0yqss6JYhXl6V7LFSbpBIOFORASk9M4i2cjdW6qqaUmAJkwjvOZ
	//EJImbNx4wUpSn/3+sV0m3OFlV07GUggqrAyLXiV5JwyohO1kY8ODp9IzKzXDVv
	i9j7yuecflO66WSIBAZzkh7depP73zFHjadXpzmGIYlybw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqj63g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:50:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495c71055bso1747800185a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309422; x=1796914222; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=iazWbq8VPcHnnf4cmKono30rWL5grKPV6QS9RgH+jUU6tYgZ1d/0Nciv3oxqVZYvwJ
         07JAtl5SRSmBeBnlMbg+x/64xXjU+O/iOi1lpJsI+pcLT1D7syeEmqmREaE5VJrGcDn7
         kVPnblVwxQKm1mTuuqU/MddEe3ddzv5ldLOWjrz212FkT1pqhX5Jj7+81QcpdqtkK0m3
         3BlwGGuU3eLU6TEz607ol/mXZi/3/BUuX0RIPF1DoPc/ErVcGsWVyyHZjkU+sVeRj9Wq
         LKPgaWMYhx4Wml6zdlT+bb6/BjxrVM1koLX+gcuaERARszElkLfPPQG/M8Xmj/IqKw6Z
         j53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309422; x=1796914222;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=E0OQpkYLneaKvWOaL98+fnqyZwO2hpZiEOVDi5/Yb11+gu1C3H1NXJfHKSVYC/0Ljg
         AbL9XP9FHIC73T7dckR07gG6Meh6Gt5gfZ7m4Wg7chyHM4qemcpHUi5jM07zM9hQvW+w
         5KQLo6NxYZDG7bDYX0RyO7O+tKV8OjbHv5j/8ognMpihma/L6tBl7/bzOOWHwkmVwPmT
         9hSAyYopKN66oxunF7dbK0DxiIvkA/eSjiE6Se2MQQAbmuYQH1wj5qlMzNZIAKwG2v51
         n3UbNHnrV8FskLv5w+VdOs/qS4XN9KZxpmvRLrhqRTFPB88X5Tn2cHS9s7rYAgHpBPWV
         jHZQ==
X-Forwarded-Encrypted: i=1; AL+hErGvN8fRBk2a4IhSUl0ax7GLilCf3RhxfWpGfu1GQjzV1slJyqYezq3CUs5nHXp1tfeq2L/gRab4Kqzw@vger.kernel.org
X-Gm-Message-State: APuU4Z/2XqgP/zl75H+luBzcXUKu+xicgAFMZJe0GkWUvxMmh0k05/08
	m5amJnjdjWikeZdNO8nc8/shc7wMbjhagF6j6nX8UuwsbizeZye7pWoV2miZ/+KzORrFRo/wOk7
	0HbcGRWzImIOTM6DTSHveGiZHZrLq7DP+rt51rKxoRxUlTMbAzKRrG8ZQ8uQTWbG8
X-Gm-Gg: AZFdTZeYmJRBTmoPNBviTuV6shiC/NZzbMF9Cd1OVBRVKTOet+1NiYRcEg29eAFbmye
	FlibuqDXWBBSBRJ3VnSmH9kpgxExscLV6w0Svqfrhdx/ACQlT86CfW3ukh2SmoAtXmiGtb6eEgp
	N2bM2iB6+56lB9i00/KgM1FkLO7xdvQWKnt7+Da7Ax7HcDK22cQlJEgB/MDhbPI0/rRQPHdOl3Q
	iVKpp6ZswlzpLekQzNIHe5YARKOW65e8585M887TN2+mW46ltshEl8+XYBhBuvB71pUBRDicdFB
	nhdGRuVRPOPkidu6II5sQiNQ1n7kMbFz6rnp85hOqUfJYMeQkaohhZi6xqjrzcjilNKLuAEPYpR
	zxXOixIqDoAXSEsrDwuNG2F9pWGw2+mWEPIlbHaqCV1ycWP2mFIA8eNvonFClgjg=
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327799485a.38.1796309422098;
        Thu, 03 Dec 2026 06:50:22 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327794485a.38.1796309421505;
        Thu, 03 Dec 2026 06:50:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm83121765e9.13.2026.12.03.06.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:50:20 -0800 (PST)
Date: Thu, 3 Dec 2026 16:50:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 4/6] clk: qcom: add the TCSR Clock Controller for Seca
Message-ID: <k2oitcreotncfitecb5i2mt6tr7obvigu4scolrrhbpwszd5mh@xyaftnbc3mni>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX0J4MIt42h2TI
 CA1nnn2arwj2LJ0DnFq+WKfn3QNEItrEqJB++y5Zz7WuTUpBSvcZKq0k4CnDFttNmB4S8L8yKIg
 PRKlUWMXyILR2ThyLinQFUIIK7iezi0FbqR2nEYgNw8gbFo7g3ZssInueclOsoyoTlSBu+phoxl
 8xHRHNw2F2DCRnTW5+yKnWnHUdYrP25AMevSi+fW5AIBetiw8O7+h/WfH+P0TEa3uEnwqKdbSxU
 20DC3FIORY93SnhLwmuv+0ffyE4E8AGljzNJI0FU1UlgIUtftjgMLE2FhIT7SqQMC2Fe16Zvo/S
 inn33zovu1J7LMRGd/1cabvCU8DWOyIwnrG9dYGMOnqYV7bTHw8KtDhaj3QOgTKXuSLtoEVxTFp
 a+7H1XpTbM/IDxsr1xUBtEsntKIExSOu6IbfqnFLGMuqvqjcU/BVAWRgbeyAEMvU7X4P7jXCwE3
 fs72OFaxVapKHvjW4TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX5m412nMTjUej
 uH1X5Z7K2y05iRP9+fUByNngcFZ+3lVC0dxznxCECvbe9aexZa6UUEwaO+KfOCZvhzW9W/ZmpxU
 bP+QVSh9IxVx58glR/ZUzmnuS1/F4T8=
X-Proofpoint-GUID: oNzMftH9E5Knf6n4-BCa17GAvbVQVSVu
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1181af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3wNm4r6N62S4i1lhR1kA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: oNzMftH9E5Knf6n4-BCa17GAvbVQVSVu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 26-11-27 12:41:33, Bartosz Golaszewski wrote:
> Add the driver for the Top Control and Status Register Clock Controller
> on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
