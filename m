Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764776;
	b=X7+D/T4u8ZFMGcrxgJqLOWOujas+Ckm2IdxOkY+Ndaje+pD0L/xuWLVEt27we2a50gnQ
	 g+oM/bGmlUi92oN1ae1Y/eLlooakypJF5uKznWJLbdxFHtUEO4LR/qTZMvYE/WZPsMnGG
	 SFlQ6ZZTfg2nwy6A53OgSp2+nJFcekApIMqcENdgq/kWzAfPz39bJyvndFXRZqM9mcpq8
	 iW4bWkyRhU+E9ePch/rIbWDTVZhxih/NhdofF6iIWuwDvtgx8kBEDtXSqR97QNLSTfll0
	 ENZj3JLG7kWo+gFfq+ZPw1RwpBw00cRVYY+qjQE8VcgRMHTJZJ4FFa5c0Uuo3xe2nCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
	b=Bw3JMxh9DxarXZunBSz4DwiPDQvW/tSWta0tGheoH8hrq5SJTWL0AF04xvJYYuS9EaAC
	 Ewbdw9S5vAvK347E1LUWhckLC/xEvranZwLQ3NAWDFXwEqza/NOMN8ec6U7RMLHts5hPV
	 /9+PgurdLlmbXx9tXJMtNnmQzt8d9vbhwbF1zgWgDVv0KSEGKGTa4nQOoGb42XYeRIwh9
	 uo3LUbJtFrYhfO4zoRmtxt6AqS1yHxo7GfSQQbASQnT7WqxL0eCQIJw9B8l64YsJfa9LC
	 NGitZnRob0cX3YvvQODLEFd52do3JUraLurphwGr/YteMtbJ95Tbk3ZtUBMqTycf/cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYEwIsYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C876B606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C876B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYEwIsYh
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so27939366b.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:19:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796764774; cv=none;
        d=google.com; s=arc-20260327;
        b=baEuQJ/BhBjEVKwvTnJEtTnNjzNnw0+tVKcG29Weiv1RTtcZfyb1FLiQMd0EMR33WX
         ng5MsVtHKBuGHJptgYH0qWEzqtg+qqOhZN1aScxfqRPMYe1+Phj3odRlCLbS309s0mlo
         JpewOIEJXJpSilWfSmr99af4gLtwGyUVtzJeLuTjfMsMJnaMPMvwWZ9a0GKdBgtNiIA3
         O9CqI9Q/33XxdaWTvL2DbylP45zqoMjuicijX0sLneuYbdcrWjK7GIcfB87Dnai4aIkF
         r4LbScusSW9AIqWyJa082ADmUsPMdAB9B4S/H88pn4tsAaxSaKr6wBDt9qrd848xEsA9
         99wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        fh=ZguUhIbDhidRaqJt0g0ptDdrrHwAJycmUH3uG12TWig=;
        b=OdqYD9b+tFb3igewGEC4NSpi59rV5v5lk+8gjTH3lLml68cX4u0l9g5w8P6dO7+I2p
         74eyipacf3xO+WFkt0JBHFVBmiCAb4dyf3Xcf/RVdvaJ9VroMpaw88/Q/uEnz/KoIbjN
         kKUuobhzH4Bu/+ZjZ+1VUMZTLCxFlWscO2l1Ic30bvWx58WRCytTsGhqEnSjGB6gLuPL
         QVWwlREGZz0iTRxlEWHgva2YkpG5kB+wYHnDtKBFS28cFH7gmn9i6F2bnguLPVi/Ci4I
         r0myZqH3mIbbN4xMPAyt3l0YUTy96Sr5elXlz+MlEcI7/OATQ4bMS5XVMPaU0P65U3bf
         P2rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796764774; x=1797369574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        b=IYEwIsYhmrfx15+83O2q3/SFRDxLBccJwE+FSaaZ2m5EVoSgH5Yd+TM2JWESmbivC1
         4+dJlmHGHTqxYsfWGNlRUFVvqo+n5SVNag8GEK52hpKjt5bKqUk4PuG9lWHNodbxuPpL
         dn5PPkoWCa6T5VYcep5aOSNT2tg3d7irXhJC3+TE3kyVOPQK+yVy1LKAbJJ65iSmwxe4
         4zAIDZVxx3jUrEqMwnwasd/rkGdLZ6if4TjksdYmy5O6o5Jmm/kdU8tzZ4JrTQPH3aM/
         Z6Ynyf35A/zScc95A6RlV8yt7vTRqiDtaxpr3Tgjbz7T0bpuC0NbouOcusxEmeSmaWoo
         BNhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764774; x=1797369574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        b=dEGPmirOICBaLgOo/smyfzjMMWJ079iXcrC6aZcLwu/Drayc/ZrL4522WdP7INkG0Y
         c7OLH85HmsZTaeTxCes4tJPAM28181Nz+qicIf79DL+Q9F9DxwK4uq+lsUhHGY0Y9cb5
         7KDlUaYAfhFSR1x6LeF/An5Y4zD9axfL03GWJp1XhwwpETp3BrfjErz1lVIE808kvQJy
         H7VrZg2joVFDf8zgZqQSNMhkssKedmKhZ/xD35K+cazvXJYNCc7vC4S0cFiNhuCS4nY5
         pXu4CWnIQy92K6Rk4FwvBEUh5fSjCTylvKhpVvU1/EdzoefrCtEAFVsMeNxubNitZcJ5
         WkEA==
X-Forwarded-Encrypted: i=1; AL+hErG8iFxcHjxGtYAWbdX8uLwzCYeie4up+ScqaP9IOPWsQEz6tp0puZgPcGfxtHOX1IXRcS0EbF4zrZVX@vger.kernel.org
X-Gm-Message-State: APuU4Z85bIL9jiI8vbqjorFYaOn8ZCHOh5gC3009Loyhq+YSdnZkvBIe
	lIX2RtwZcSRtVMgxz6xvNXOJHFdun5umNyS5IiZrps9T5/lTVcwwnv/FfoEubs8eZr5BXumr4ij
	XuNLmiB7VN56BCjHq/7nu6PceMqKvrNE=
X-Gm-Gg: AZFdTZd2dILiVouE/tRPq0Q911VkuquAXVDW59Wxs48o5o1kZRbI1CbWz2PHDZbe9YF
	qVxdyf6gaS+rM9tk7ZDoUxbi83S4nhB5TtYjl2DU2heGFSo3Hy0hkj+4UChosJ464JaMnzIstxR
	vn1lpsrd3GbkVwFsq0SI0Nwx4PA/oOuRaKSjtMR7wM0QKdx9DqyZeUs+krFg1C296Fj1hX1GIwq
	9IIRW5wOKb+B319mm8i/hzEb8NW1WbUHjh0PHK9mcgaxWG3elv5Qjlyqi8m3xWu3xaO558EnD8b
	yL9AVYcKfoxQNgl3Vd5USZGR5MfLmONaKZLHroxlOeDJPoP11YpWMf41pBY8uyaF7rL3GgGK66h
	tqBkiZIjnVchQf7G2WxK8Eyalk+GwuzNFu4Wd
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c55960b65a8mr42940966b.19.1796764774048; Tue, 08 Dec 2026
 13:19:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:19:33 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <37ecd4c5-e768-486f-a7b3-2e8a46e4d4df@fairphone.com>
References: <CA+7Hbh+=SOYBqqQN_z6869s54hE9QpKSr-mZ0+2EtdNG=DMPbw@mail.gmail.com>
 <37ecd4c5-e768-486f-a7b3-2e8a46e4d4df@fairphone.com>
Date: Tue, 8 Dec 2026 13:19:33 -0800
X-Gm-Features: Aa3M54qcK4Phkd4234IO-IJ_2RAYr8XsAnyoq19d8vodgKIuGRW_KDK_Hw2tTgg
Message-ID: <CA+7Hbh+3h94JoEtSfdXxrgJeVrv06+WKQFpe0qhxfEUc39zNZQ@mail.gmail.com>
Subject: Re: Surface Pro 11 OLED: tested optional vddio for DW9800K (re:
 [PATCH v4 0/3])
To: griffin.kroah@fairphone.com
Cc: sakari.ailus@linux.intel.com, git@apitzsch.eu, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Griffin, Sakari and all,

I have a follow-up on the runtime focus ramps in dw9719, separate
from the optional vddio work.

I applied a small endpoint fix on top of your complete v4 series.
It makes the park ramp reach its final step and the resume ramp
reach the requested focus position. The ARM64 driver object built
cleanly with W=1.

Separately, on my Snapdragon Surface Pro 11 OLED, I instrumented our
existing board driver and checked the DW9800K register directly.
In six runtime suspend/resume cycles it parked at 512 and restored
479, 513 or 549 exactly, twice per position. That run used our
board driver, not the standalone patch on v4.

Would you prefer that I send the endpoint fix separately, preserving
the current park position for each actuator, and leave any DW9800K
midpoint parking change for separate review?

Thanks,
George

On Thu, 26 Nov 2026 16:10:59 +0100, Griffin Kroah-Hartman
<griffin.kroah@fairphone.com> wrote:
> Hello George,
>
> Re-sending in plaintext...
>
> On 11/21/26 22:46, geoca wrote:
> > Hi Griffin, Sakari and all,
>
> > Would you prefer the vddio support as a separate series after the v4
> > binding settles, or incorporated into a subsequent v4 revision?
>
> I'll put out a new patchset version soon enough, a solution for this
> could be you using a tool such as B4 to list my patch series as a
> dependency, then you could just send it out as I churn out more
> revisions until successfully mainlined.
> Otherwise, I only work a day a week so waiting for me to finish might
> take a while.
>
> > Thanks,
> > George
>
> Thanks,
> Griffin
