Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244143;
	b=LZhq8wfEum9I4Kwhjex079nqQ9himHLgIMsnYRNyh/q7yQMP3hK0oa2mtYLfCgDlX9Lt
	 w7ZXrUkOc4cnPOJFxy4rhgfXc2QaAlVQ4r5VGcHLqguRQ87E1ePffW02jXvrhOPjX0BM2
	 TmqHJo5h1SrvjsIJcM1NiCzGbla6xySuDFDu1X8yz0TFYF7v9hSpPYKUgD1OLf+PPx2RQ
	 ROiN0/6GX+VBRz2qBfhniZRkO1EGFzT2S3VzecV8ESd8BrN6MRB1mtzF+SvrpeXd8xaOq
	 2pbtFUnG0qF5pxFQ4ypfSxJ+r+GCf1q5kpKnbXLQvOoy8/MJIcSU8k5GmLSqHp0cq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
	b=sqchAfwlMIoQlGLcp84iQLygq2jkVPeWpkALkVFe1NJnW65CmdDlgtwIh40Bi8Zg4dE0
	 QMP4UvEl9v8v01RoU+nTPAEa89dsAuIrPOOBVMMHDuhUwuR40MnxXhi27V9D4fjGNE7GC
	 2McLhORYecylQgwJjoPnBTKb8uW1O0cLIoEsAk2jWRQxqxHjx5rgNNhINnWqEmNhxgoQw
	 oaDbD/+eYCKzXx/7ZtMq7aaniGf9GrfwFCLYGR/PnYSdxQzb0n19JT0++sFVuRX3BZxl2
	 IZcueydonJ23W1rPAFsyAgcgsfjq8KhgJL+Ym5vYkAis6AHOnssziGw1AN0Sw2f1qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22E0606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22E0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VNE6115777
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=; b=CyzjuD7q797DkPyy
	UE+75p+E8ypqwwsNR1jI0F6XClIiWa/9l0bEK0x7JFGPYz/U03u8g+7hRYZm96Tr
	jyx+SYZBEFM4umIq8WqzkRfChEdKDX4nHPrKd73jB3H8K2bazPlpEmmWp8j4UIAg
	KdbmLN8SNtBiH5j4cmAMKn+lsLLPpjhFSXBw6eGWSlQb56r8L/yZ++ZEyFArdSOJ
	Ze4nvBlzwGrrdrhlulKHvV96oKE5WoaGqrZZ3KWP8Y/+wLVEhJmMYgcO8blLx0aW
	APldmpauhw7wHIjAWlAADox/J70tf3H6OSGIg0ga0TiRj06QRRVo6VghzomXI9I0
	F0zMlA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshr67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9767451cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244140; x=1797848940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=S9XpYGAEw21/T5e7dHfFU6BT4ZrCu3u6YfffkFBT1xREF//zBB+jcut8KZsRFAKYEU
         eQlYeb/4Uj6AHxOr+FQwfmSrPBavMx2spj68l5iheXQbMZEyZYzfUZXv0Dok3gLrRiZT
         3TYFDUTygbOgoaWLM3kPpb54UFQPH6zjd2gJu69dz3/z1RT43nURc958Y8nb7wDz7Nt/
         DHaychatC6rt9YaPlRSDlw+OrkLGcNcKWZH2CR2dG8Mj3CUzk13qk8qPFEZO1DMJIZyw
         whXEcJGMgEZtwU+zsgzRh2DVgZs2+QgN29YBori6m3PDAV/lG2PtOQI8aVh+O9qhA8rU
         w3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244140; x=1797848940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=L7glzjOVQJ8lwHQ2K96C37cA1oYpDBYuEnHtrW4PIoLv3s9yNBB4z6gJEL3GNx7xUu
         A+6bXyHfJJPVg9L5nxDcUmmC6Ek3IBwwGasVire4c0dpzvAs9eu/p7jYRkABfzGR3ZAK
         u7fJZ5xGjf/JE8rGNmwhHPpE8jhoJOJsNFSSF2Z/aC3+7ko/o/S7PSmGobGXvv/W5saR
         L6bTILctpmjArYbOKGZzhCl7BD+BLaNNbZ7lKfVUosdSHfxk6sG/g1m3ty5RhpS1+kCX
         yt8X5IYLuGNX3fmyGf7D1+W+Epo7LxXEl+tZ07N6MJnu0T1UuKdLRjvdkafrvlNLE1X2
         X3fA==
X-Gm-Message-State: APuU4Z9JL1Ubn4lbAX1gqvI3AZVJN6MP2t+K//GSSPSDbFohXpfua/Ar
	WwKmis3+cMrWK0A4WMaAcARjxDf661QC5dUSig09YEjJyKmTmJuegkm1SZHbg4590285MyzYS9b
	vdjuolRmIl3kpL/J5xFHTVjK7cYbsjmxHxKLLjc4FK2vS3MkaZf0ARBzMQVB0CP6b
X-Gm-Gg: AZFdTZfvES2NZ4Ko7ikecxsYDq4LgpwyOI6/EUgkmKQfSjgtDKC3JalcoSZ7YAqpKn9
	qn4ykpUeIHeWBi5Fl31tcInZy8zMkbtBn4SKVLSe+rMRGY1hAjzUCQvl56YhEzyQpUrZV+9wJ8H
	v3r/ewmDnlGJ5ihMuF3KTeK8azJPIhwWMJ01MKvJiAhyRgTveJ6h/axaqNnu+PbgIFfMuvq2JWM
	imCqWj0WmwEoaTv9PJE3qc46Ua8BsYpw4deP9l5tpi3qGlnAR2k0foYroF4uvbE416fztsHrFeV
	vTXIadJhy3V0INqJaq5SrHPQaZU0oXGqlUAx/E/9o81ZVVGSXhFXw3Cu31bkh0jVkRj/m6hnZru
	JsBLpWVGOLPwdumOQi+Nrh/HSUL8nJw3JCuPTZaVhPtQcem0cm3r8W4hiYzOLv7Wmr5gjQqA=
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689331cf.1.1797244140105;
        Mon, 14 Dec 2026 02:29:00 -0800 (PST)
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689101cf.1.1797244139626;
        Mon, 14 Dec 2026 02:28:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.28.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:58 -0800 (PST)
Message-ID: <5598a9d1-557a-47cc-a984-2dab188e29d1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:28:56 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: Add Razer Edge 5G
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4ifdWQva7ZWx
 U4ot+DDj2tEq5LX5wOicI0/lb2ycdNStaD5BSUWndM+VhG8b4sj+zuZ9tw8DNtLH7i/MrLtUgQ+
 sguAZ+1afYOTDB0EAdjVJA40L72rPqQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXz+SxbbWtF7d6
 WCdtMBpE5P2DKvMokoVBJ6R8AoPNx/dVFRksTQ1wSzn6IPJeGmIzkIV3g3Bi5yN74KVmXOyaZch
 vhUCYUU9Fg26xGRMIPDI83oueWfXEGPj9tIyahedwDEl/Kj3QqJ85CwEJFkC8zvt5/8EX9lZDMN
 0g4GnuJ6XOQAq0Ato4OM1LJXPDb6IvJHc1dWFISmbJ2SwUPm42mXfXvbO/eVzlI/CEatlJH+2/x
 63YmqEngABEPoewuSIGCxvmfD4/6KGychmxEAPNmJS20I+d5SYzBU9qj0fuYfVuazERbHxX7MC/
 VSUYrgcqC8TvPWCnUYbjF/IvkXZfvva19dtXfsSoSdwEhkjJ7/sLKxjgwSAl9PjwCRhubQggYwd
 a3hnodoMQ62QN6zSsZDRMOqHTXO6etquNOrKIwtYZRrsZHa++Q/RMrL/1V6yheL3nV0kdNoBlLO
 tMw44X2Ue16U6njJJ6Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fc4ed cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=nJGDQiZmoGDYGG0cc0EA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: EacRnk0bFLLE2uMa-oYup-1D5zWc6usL
X-Proofpoint-GUID: EacRnk0bFLLE2uMa-oYup-1D5zWc6usL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>

[...]


> +/ {
> +	chassis-type = "handset";

"handheld"?

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
